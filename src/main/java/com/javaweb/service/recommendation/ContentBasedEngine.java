package com.javaweb.service.recommendation;
import org.springframework.stereotype.Service;


import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import com.javaweb.dao.IProductAttributeDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.ISkinProfileDAO;
import com.javaweb.model.ProductAttributeModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.SkinProfileModel;

/**
 * Động cơ gợi ý dựa trên nội dung (Content-Based Filtering)
 * Tính điểm độ phù hợp giữa hồ sơ da người dùng và các thuộc tính sản phẩm mỹ phẩm
 */
@Service
public class ContentBasedEngine {

    @Autowired
    private IProductAttributeDAO productAttributeDAO;

    @Autowired
    private ISkinProfileDAO skinProfileDAO;

    @Autowired
    private IProductDAO productDAO;

    /**
     * Gợi ý sản phẩm phù hợp cho người dùng dựa trên hồ sơ da
     *
     * @param userId ID người dùng
     * @param topN   Số lượng sản phẩm tối đa cần lấy
     * @return Danh sách sản phẩm được xếp hạng theo điểm tương thích
     */
    public List<ProductModel> recommend(int userId, int topN) {
        if (userId <= 0) {
            return Collections.emptyList();
        }

        SkinProfileModel skinProfile = skinProfileDAO.findByUserId(userId);
        if (skinProfile == null) {
            return Collections.emptyList();
        }

        List<ProductModel> allProducts = productDAO.productFindAll();
        if (allProducts == null || allProducts.isEmpty()) {
            return Collections.emptyList();
        }

        List<ProductAttributeModel> allAttributes = productAttributeDAO.findAll();
        Map<Integer, ProductAttributeModel> attrMap = new HashMap<>();
        if (allAttributes != null) {
            for (ProductAttributeModel attr : allAttributes) {
                if (attr != null) {
                    attrMap.put(attr.getProductId(), attr);
                }
            }
        }

        int maxSold = allProducts.stream()
                .mapToInt(ProductModel::getProductSoldQuantity)
                .max()
                .orElse(1);
        if (maxSold <= 0) {
            maxSold = 1;
        }

        String userSkinType = normalizeString(skinProfile.getSkinType());
        Set<String> userConcerns = parseTokens(skinProfile.getSkinConcerns());
        String userAgeRange = normalizeString(skinProfile.getAgeRange());
        Set<String> userAllergies = parseTokens(skinProfile.getAllergies());

        List<ScoredProduct> scoredList = new ArrayList<>();

        for (ProductModel product : allProducts) {
            if (product == null || !product.isActive()) {
                continue;
            }

            double score = 0.0;
            ProductAttributeModel attr = attrMap.get(product.getProductId());

            if (attr != null) {
                // 1. Phù hợp loại da (Trọng số: 0.3)
                Set<String> productSkinTypes = parseTokens(attr.getSkinTypes());
                if (userSkinType != null && !userSkinType.isEmpty()) {
                    boolean skinMatch = productSkinTypes.contains(userSkinType)
                            || (attr.getSkinTypes() != null && attr.getSkinTypes().toLowerCase().contains(userSkinType))
                            || productSkinTypes.contains("all")
                            || productSkinTypes.contains("tat_ca");
                    if (skinMatch) {
                        score += 0.3;
                    }
                }

                // 2. Trùng khớp vấn đề về da (Trọng số: 0.25)
                Set<String> productConcerns = parseTokens(attr.getSkinConcerns());
                if (!userConcerns.isEmpty()) {
                    long overlapCount = userConcerns.stream().filter(productConcerns::contains).count();
                    double concernRatio = (double) overlapCount / userConcerns.size();
                    score += 0.25 * Math.min(1.0, concernRatio);
                } else {
                    score += 0.125; // Trung hòa nếu người dùng chưa điền vấn đề da
                }

                // 3. Phù hợp độ tuổi (Trọng số: 0.15)
                Set<String> productAgeRanges = parseTokens(attr.getAgeSuitable());
                if (userAgeRange != null && !userAgeRange.isEmpty()) {
                    boolean ageMatch = productAgeRanges.contains(userAgeRange)
                            || (attr.getAgeSuitable() != null && attr.getAgeSuitable().toLowerCase().contains(userAgeRange))
                            || productAgeRanges.contains("all")
                            || productAgeRanges.contains("moi_do_tuoi");
                    if (ageMatch) {
                        score += 0.15;
                    }
                }

                // 4. An toàn dị ứng (Trọng số: 0.2)
                if (!userAllergies.isEmpty()) {
                    String fullIngredients = ((attr.getIngredients() != null ? attr.getIngredients() : "") + " "
                            + (attr.getIngredientKeywords() != null ? attr.getIngredientKeywords() : "")).toLowerCase();
                    boolean hasAllergy = false;
                    for (String allergy : userAllergies) {
                        if (!allergy.isEmpty() && fullIngredients.contains(allergy)) {
                            hasAllergy = true;
                            break;
                        }
                    }
                    if (!hasAllergy) {
                        score += 0.2; // An toàn, không chứa thành phần gây dị ứng
                    }
                } else {
                    score += 0.2; // Không có tiền sử dị ứng
                }
            }

            // 5. Mức độ phổ biến của sản phẩm (Trọng số: 0.1)
            double popularityRatio = (double) product.getProductSoldQuantity() / maxSold;
            score += 0.1 * Math.min(1.0, popularityRatio);

            scoredList.add(new ScoredProduct(product, score));
        }

        scoredList.sort((a, b) -> Double.compare(b.score, a.score));

        return scoredList.stream()
                .limit(topN > 0 ? topN : 8)
                .map(sp -> sp.product)
                .collect(Collectors.toList());
    }

    /**
     * Tìm các sản phẩm tương tự với một sản phẩm mục tiêu (Content-based Item Similarity)
     *
     * @param productId ID sản phẩm mục tiêu
     * @param topN      Số lượng sản phẩm tương tự cần lấy
     * @return Danh sách sản phẩm tương tự nhất
     */
    public List<ProductModel> findSimilarProducts(int productId, int topN) {
        ProductModel targetProduct = productDAO.productFindById(productId);
        if (targetProduct == null) {
            return Collections.emptyList();
        }

        ProductAttributeModel targetAttr = productAttributeDAO.findByProductId(productId);
        List<ProductModel> allProducts = productDAO.productFindAll();
        if (allProducts == null || allProducts.isEmpty()) {
            return Collections.emptyList();
        }

        List<ProductAttributeModel> allAttributes = productAttributeDAO.findAll();
        Map<Integer, ProductAttributeModel> attrMap = new HashMap<>();
        if (allAttributes != null) {
            for (ProductAttributeModel a : allAttributes) {
                if (a != null) {
                    attrMap.put(a.getProductId(), a);
                }
            }
        }

        Set<String> targetSkinTypes = (targetAttr != null) ? parseTokens(targetAttr.getSkinTypes()) : Collections.emptySet();
        Set<String> targetConcerns = (targetAttr != null) ? parseTokens(targetAttr.getSkinConcerns()) : Collections.emptySet();
        String targetType = (targetAttr != null && targetAttr.getProductType() != null) 
                ? targetAttr.getProductType().trim().toLowerCase() : "";

        List<ScoredProduct> scoredList = new ArrayList<>();

        for (ProductModel product : allProducts) {
            if (product == null || product.getProductId() == productId || !product.isActive()) {
                continue;
            }

            double score = 0.0;
            ProductAttributeModel otherAttr = attrMap.get(product.getProductId());

            if (otherAttr != null && targetAttr != null) {
                // 1. Cùng loại sản phẩm (cleanser, toner, serum...) -> Thưởng 0.35
                String otherType = otherAttr.getProductType() != null ? otherAttr.getProductType().trim().toLowerCase() : "";
                if (!targetType.isEmpty() && targetType.equalsIgnoreCase(otherType)) {
                    score += 0.35;
                }

                // 2. Độ tương đồng loại da (Jaccard similarity -> Trọng số 0.25)
                Set<String> otherSkinTypes = parseTokens(otherAttr.getSkinTypes());
                score += 0.25 * jaccardSimilarity(targetSkinTypes, otherSkinTypes);

                // 3. Độ tương đồng vấn đề da (Jaccard similarity -> Trọng số 0.25)
                Set<String> otherConcerns = parseTokens(otherAttr.getSkinConcerns());
                score += 0.25 * jaccardSimilarity(targetConcerns, otherConcerns);
            }

            // 4. Cùng danh mục sản phẩm (CategoryId -> Thưởng 0.15)
            if (product.getCategoryId() == targetProduct.getCategoryId()) {
                score += 0.15;
            }

            scoredList.add(new ScoredProduct(product, score));
        }

        scoredList.sort((a, b) -> Double.compare(b.score, a.score));

        return scoredList.stream()
                .limit(topN > 0 ? topN : 8)
                .map(sp -> sp.product)
                .collect(Collectors.toList());
    }

    /**
     * Tính toán chỉ số tương đồng Jaccard giữa hai tập hợp token
     */
    private double jaccardSimilarity(Set<String> set1, Set<String> set2) {
        if (set1 == null || set2 == null || (set1.isEmpty() && set2.isEmpty())) {
            return 0.0;
        }
        Set<String> intersection = new HashSet<>(set1);
        intersection.retainAll(set2);

        Set<String> union = new HashSet<>(set1);
        union.addAll(set2);

        if (union.isEmpty()) {
            return 0.0;
        }
        return (double) intersection.size() / union.size();
    }

    /**
     * Phân tách chuỗi danh sách dạng JSON hoặc phân cách bởi dấu phẩy/chấm phẩy thành tập hợp các từ khóa viết thường
     */
    private Set<String> parseTokens(String raw) {
        Set<String> result = new HashSet<>();
        if (raw == null || raw.trim().isEmpty()) {
            return result;
        }

        String trimmed = raw.trim();
        // Kiểm tra định dạng mảng JSON: ["val1", "val2"]
        if (trimmed.startsWith("[") && trimmed.endsWith("]")) {
            try {
                JsonArray arr = JsonParser.parseString(trimmed).getAsJsonArray();
                for (JsonElement el : arr) {
                    if (el != null && !el.isJsonNull()) {
                        String s = el.getAsString().trim().toLowerCase();
                        if (!s.isEmpty()) {
                            result.add(s);
                        }
                    }
                }
                return result;
            } catch (Exception ignored) {
                // Tiếp tục thử split chuỗi nếu không parse được JSON
            }
        }

        // Tách chuỗi theo dấu phẩy, chấm phẩy, dấu gạch đứng hoặc xuống dòng
        String[] parts = trimmed.split("[,;\\|\\n]+");
        for (String p : parts) {
            String clean = p.replaceAll("[\"\\[\\]]", "").trim().toLowerCase();
            if (!clean.isEmpty()) {
                result.add(clean);
            }
        }
        return result;
    }

    private String normalizeString(String val) {
        return (val != null) ? val.trim().toLowerCase() : "";
    }

    private static class ScoredProduct {
        final ProductModel product;
        final double score;

        ScoredProduct(ProductModel product, double score) {
            this.product = product;
            this.score = score;
        }
    }
}
