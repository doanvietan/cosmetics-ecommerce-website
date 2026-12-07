package com.javaweb.service.recommendation;
import org.springframework.stereotype.Service;


import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;

import com.javaweb.dao.IUserBehaviorDAO;
import com.javaweb.model.ProductModel;
import com.javaweb.model.UserBehaviorModel;
import com.javaweb.util.ConfigUtil;

/**
 * Động cơ gợi ý lai ghép (Hybrid Recommendation Engine)
 * Kết hợp thông minh giữa Lọc theo nội dung (Content-Based) và Lọc cộng tác (Collaborative Filtering)
 * Xử lý bài toán khởi động lạnh (Cold-start Problem) linh hoạt
 */
@Service
public class HybridEngine {

    @Autowired
    private ContentBasedEngine contentBasedEngine;

    @Autowired
    private CollaborativeEngine collaborativeEngine;

    @Autowired
    private IUserBehaviorDAO userBehaviorDAO;

    /**
     * Gợi ý danh sách sản phẩm lai ghép cá nhân hóa cho người dùng
     *
     * @param userId ID người dùng
     * @param topN   Số lượng sản phẩm cần lấy
     * @return Danh sách sản phẩm được xếp hạng kết hợp
     */
    public List<ProductModel> recommend(int userId, int topN) {
        int targetN = topN > 0 ? topN : ConfigUtil.getInt("recommendation.top_n", 8);

        // Đọc trọng số từ tệp cấu hình
        double cbWeight = ConfigUtil.getDouble("recommendation.content_based.weight", 0.6);
        double cfWeight = ConfigUtil.getDouble("recommendation.collaborative.weight", 0.4);
        double coldStartCbWeight = ConfigUtil.getDouble("recommendation.cold_start.content_weight", 0.9);

        // Kiểm tra bài toán khởi động lạnh (Cold-start) dựa trên số lượng hành vi của người dùng
        if (userId > 0) {
            List<UserBehaviorModel> behaviors = userBehaviorDAO.findByUserId(userId);
            if (behaviors == null || behaviors.size() < 3) {
                // Người dùng mới hoặc ít hành vi: ưu tiên gợi ý theo hồ sơ da (Content-Based)
                cbWeight = coldStartCbWeight;
                cfWeight = 1.0 - coldStartCbWeight;
            }
        } else {
            // Khách vãng lai: cân bằng trọng số mặc định
            cbWeight = 0.5;
            cfWeight = 0.5;
        }

        // Lấy danh sách ứng viên từ cả 2 động cơ (lấy dư gấp đôi topN để dung hợp)
        int candidatePoolSize = Math.max(targetN * 2, 10);
        List<ProductModel> cbList = (userId > 0) ? contentBasedEngine.recommend(userId, candidatePoolSize) : Collections.emptyList();
        List<ProductModel> cfList = collaborativeEngine.recommend(userId, candidatePoolSize);

        // Nếu một trong hai danh sách rỗng, sử dụng danh sách còn lại
        if (cbList.isEmpty() && cfList.isEmpty()) {
            return Collections.emptyList();
        }
        if (cbList.isEmpty()) {
            return cfList.stream().limit(targetN).collect(Collectors.toList());
        }
        if (cfList.isEmpty()) {
            return cbList.stream().limit(targetN).collect(Collectors.toList());
        }

        // Bản đồ lưu trữ đối tượng sản phẩm và điểm số tổng hợp
        Map<Integer, ProductModel> productMap = new LinkedHashMap<>();
        Map<Integer, Double> hybridScores = new HashMap<>();

        // 1. Tính điểm chuẩn hóa từ Content-Based Engine
        int cbSize = cbList.size();
        for (int i = 0; i < cbSize; i++) {
            ProductModel prod = cbList.get(i);
            int pId = prod.getProductId();
            productMap.put(pId, prod);
            double normalizedCbScore = 1.0 - ((double) i / cbSize);
            hybridScores.put(pId, cbWeight * normalizedCbScore);
        }

        // 2. Tính điểm chuẩn hóa từ Collaborative Engine và cộng dồn
        int cfSize = cfList.size();
        for (int j = 0; j < cfSize; j++) {
            ProductModel prod = cfList.get(j);
            int pId = prod.getProductId();
            productMap.putIfAbsent(pId, prod);
            double normalizedCfScore = 1.0 - ((double) j / cfSize);
            hybridScores.merge(pId, cfWeight * normalizedCfScore, Double::sum);
        }

        // 3. Sắp xếp danh sách sản phẩm theo điểm lai ghép giảm dần
        List<Map.Entry<Integer, Double>> sortedEntries = new ArrayList<>(hybridScores.entrySet());
        sortedEntries.sort((a, b) -> Double.compare(b.getValue(), a.getValue()));

        List<ProductModel> finalResult = new ArrayList<>();
        for (Map.Entry<Integer, Double> entry : sortedEntries) {
            if (finalResult.size() >= targetN) {
                break;
            }
            ProductModel prod = productMap.get(entry.getKey());
            if (prod != null && prod.isActive()) {
                finalResult.add(prod);
            }
        }

        return finalResult;
    }
}
