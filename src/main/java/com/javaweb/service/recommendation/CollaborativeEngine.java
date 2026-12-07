package com.javaweb.service.recommendation;
import org.springframework.stereotype.Service;


import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import org.springframework.beans.factory.annotation.Autowired;

import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IUserBehaviorDAO;
import com.javaweb.model.ProductModel;
import com.javaweb.model.UserBehaviorModel;

/**
 * Động cơ gợi ý lọc cộng tác (User-based Collaborative Filtering)
 * Dự đoán sở thích sản phẩm dựa trên hành vi của các người dùng có mức độ tương đồng cao
 */
@Service
public class CollaborativeEngine {

    @Autowired
    private IUserBehaviorDAO userBehaviorDAO;

    @Autowired
    private IProductDAO productDAO;

    /**
     * Gợi ý sản phẩm cho người dùng dựa trên hành vi tương tự của cộng đồng người dùng khác
     *
     * @param userId ID người dùng cần gợi ý
     * @param topN   Số lượng sản phẩm tối đa cần lấy
     * @return Danh sách sản phẩm được gợi ý
     */
    public List<ProductModel> recommend(int userId, int topN) {
        int targetN = topN > 0 ? topN : 8;

        // Nếu userId không hợp lệ, trả về sản phẩm xem nhiều nhất làm dự phòng
        if (userId <= 0) {
            return getFallbackMostViewed(Collections.emptySet(), targetN);
        }

        // 1. Lấy dữ liệu ma trận tương tác (user_id -> (product_id -> điểm số tương tác))
        Map<Integer, Integer> rawMatrix = userBehaviorDAO.getUserProductInteractionMatrix();
        Map<Integer, Map<Integer, Integer>> userVectors = new HashMap<>();

        if (rawMatrix != null) {
            for (Map.Entry<Integer, Integer> entry : rawMatrix.entrySet()) {
                int uId = entry.getKey() / 100000;
                int pId = entry.getKey() % 100000;
                int score = entry.getValue();
                userVectors.computeIfAbsent(uId, k -> new HashMap<>()).put(pId, score);
            }
        }

        Map<Integer, Integer> currentUserVector = userVectors.get(userId);

        // Nếu người dùng chưa có bất kỳ hành vi nào, dùng fallback xem nhiều nhất
        if (currentUserVector == null || currentUserVector.isEmpty()) {
            return getFallbackMostViewed(Collections.emptySet(), targetN);
        }

        // 2. Tính độ tương đồng Cosine giữa người dùng hiện tại và các người dùng khác
        double normCurrent = calculateVectorNorm(currentUserVector);
        if (normCurrent == 0.0) {
            return getFallbackMostViewed(currentUserVector.keySet(), targetN);
        }

        Map<Integer, Double> candidateProductScores = new HashMap<>();
        Map<Integer, Double> candidateWeightSums = new HashMap<>();

        for (Map.Entry<Integer, Map<Integer, Integer>> otherEntry : userVectors.entrySet()) {
            int otherUserId = otherEntry.getKey();
            if (otherUserId == userId) {
                continue;
            }

            Map<Integer, Integer> otherVector = otherEntry.getValue();
            double similarity = calculateCosineSimilarity(currentUserVector, otherVector, normCurrent);

            if (similarity <= 0.0) {
                continue;
            }

            // Gợi ý những sản phẩm mà người dùng tương tự đã tương tác nhưng người dùng hiện tại chưa từng tương tác
            for (Map.Entry<Integer, Integer> prodEntry : otherVector.entrySet()) {
                int candidateProductId = prodEntry.getKey();
                if (!currentUserVector.containsKey(candidateProductId)) {
                    int otherRating = prodEntry.getValue();
                    candidateProductScores.merge(candidateProductId, similarity * otherRating, Double::sum);
                    candidateWeightSums.merge(candidateProductId, similarity, Double::sum);
                }
            }
        }

        // 3. Xếp hạng điểm số dự đoán cho từng sản phẩm ứng viên
        List<Map.Entry<Integer, Double>> rankedCandidates = new ArrayList<>();
        for (Map.Entry<Integer, Double> entry : candidateProductScores.entrySet()) {
            int pId = entry.getKey();
            double totalWeightedScore = entry.getValue();
            double weightSum = candidateWeightSums.getOrDefault(pId, 1.0);
            double predictedScore = (weightSum > 0) ? (totalWeightedScore / weightSum) : totalWeightedScore;
            rankedCandidates.add(Map.entry(pId, predictedScore));
        }

        rankedCandidates.sort((a, b) -> Double.compare(b.getValue(), a.getValue()));

        // 4. Lấy đối tượng ProductModel cho các sản phẩm gợi ý
        List<ProductModel> result = new ArrayList<>();
        Set<Integer> addedProductIds = new HashSet<>(currentUserVector.keySet());

        for (Map.Entry<Integer, Double> entry : rankedCandidates) {
            if (result.size() >= targetN) {
                break;
            }
            int prodId = entry.getKey();
            ProductModel prod = productDAO.productFindById(prodId);
            if (prod != null && prod.isActive()) {
                result.add(prod);
                addedProductIds.add(prodId);
            }
        }

        // 5. Nếu chưa đủ topN sản phẩm, bổ sung các sản phẩm xem nhiều nhất (Fallback)
        if (result.size() < targetN) {
            int remaining = targetN - result.size();
            List<ProductModel> fallbackList = getFallbackMostViewed(addedProductIds, remaining);
            result.addAll(fallbackList);
        }

        return result;
    }

    /**
     * Tính độ lớn (L2 Norm) của vector hành vi người dùng
     */
    private double calculateVectorNorm(Map<Integer, Integer> vector) {
        double sumSquare = 0.0;
        for (int val : vector.values()) {
            sumSquare += (double) val * val;
        }
        return Math.sqrt(sumSquare);
    }

    /**
     * Tính Cosine Similarity giữa 2 vector người dùng
     */
    private double calculateCosineSimilarity(Map<Integer, Integer> v1, Map<Integer, Integer> v2, double norm1) {
        double dotProduct = 0.0;
        for (Map.Entry<Integer, Integer> entry : v1.entrySet()) {
            int pId = entry.getKey();
            if (v2.containsKey(pId)) {
                dotProduct += (double) entry.getValue() * v2.get(pId);
            }
        }

        if (dotProduct == 0.0) {
            return 0.0;
        }

        double norm2 = calculateVectorNorm(v2);
        if (norm2 == 0.0) {
            return 0.0;
        }

        return dotProduct / (norm1 * norm2);
    }

    /**
     * Lấy danh sách sản phẩm xem nhiều nhất làm giải pháp dự phòng (fallback)
     */
    private List<ProductModel> getFallbackMostViewed(Set<Integer> excludedIds, int limit) {
        List<ProductModel> fallbacks = new ArrayList<>();
        List<Integer> topIds = userBehaviorDAO.findMostViewedProductIds(limit * 2);

        if (topIds != null) {
            for (int id : topIds) {
                if (fallbacks.size() >= limit) break;
                if (excludedIds.contains(id)) continue;
                ProductModel p = productDAO.productFindById(id);
                if (p != null && p.isActive()) {
                    fallbacks.add(p);
                }
            }
        }

        // Nếu vẫn chưa đủ, lấy tất cả sản phẩm đang kích hoạt từ danh mục
        if (fallbacks.size() < limit) {
            List<ProductModel> allProds = productDAO.productFindAll();
            if (allProds != null) {
                for (ProductModel p : allProds) {
                    if (fallbacks.size() >= limit) break;
                    if (p != null && p.isActive() && !excludedIds.contains(p.getProductId())) {
                        boolean alreadyAdded = fallbacks.stream().anyMatch(existing -> existing.getProductId() == p.getProductId());
                        if (!alreadyAdded) {
                            fallbacks.add(p);
                        }
                    }
                }
            }
        }

        return fallbacks;
    }
}
