package com.javaweb.service.recommendation;
import org.springframework.stereotype.Service;


import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;

import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IRecommendationLogDAO;
import com.javaweb.dto.RecommendationDTO;
import com.javaweb.model.ProductModel;
import com.javaweb.model.RecommendationLogModel;
import com.javaweb.util.ConfigUtil;
import com.javaweb.util.JsonUtil;

/**
 * Service điều phối gợi ý sản phẩm cho toàn bộ ứng dụng và ghi nhận nhật ký gợi ý
 */
@Service
public class RecommendationService {

    @Autowired
    private HybridEngine hybridEngine;

    @Autowired
    private ContentBasedEngine contentBasedEngine;

    @Autowired
    private IRecommendationLogDAO recommendationLogDAO;

    @Autowired
    private IProductDAO productDAO;

    /**
     * Lấy danh sách sản phẩm gợi ý cá nhân hóa cho Trang chủ
     *
     * @param userId ID người dùng (0 nếu là khách vãng lai)
     * @return RecommendationDTO chứa danh sách sản phẩm và thông tin gợi ý
     */
    public RecommendationDTO getHomeRecommendations(int userId) {
        int topN = ConfigUtil.getInt("recommendation.top_n", 8);
        List<ProductModel> products = hybridEngine.recommend(userId, topN);

        if (products == null) {
            products = new ArrayList<>();
        }

        // Ghi nhật ký gợi ý vào recommendations_log nếu người dùng đã đăng nhập
        if (userId > 0 && !products.isEmpty()) {
            try {
                List<Integer> recommendedIds = products.stream()
                        .map(ProductModel::getProductId)
                        .collect(Collectors.toList());
                String idsJson = JsonUtil.toJson(recommendedIds);

                RecommendationLogModel log = new RecommendationLogModel(
                        userId,
                        "hybrid",
                        idsJson,
                        "home_page"
                );
                recommendationLogDAO.insert(log);
            } catch (Exception e) {
                System.err.println("[RecommendationService] Lỗi khi lưu nhật ký gợi ý: " + e.getMessage());
            }
        }

        return new RecommendationDTO(products, "hybrid", products.size());
    }

    /**
     * Lấy danh sách sản phẩm tương tự trên trang chi tiết sản phẩm
     *
     * @param productId ID sản phẩm đang xem
     * @return RecommendationDTO chứa danh sách sản phẩm tương tự
     */
    public RecommendationDTO getSimilarProducts(int productId) {
        int topN = ConfigUtil.getInt("recommendation.top_n", 8);
        List<ProductModel> products = contentBasedEngine.findSimilarProducts(productId, topN);

        if (products == null) {
            products = new ArrayList<>();
        }

        return new RecommendationDTO(products, "content_based", products.size());
    }

    /**
     * Ghi nhận sự kiện người dùng nhấp vào sản phẩm được gợi ý (Click-Through Tracking)
     *
     * @param userId    ID người dùng
     * @param logId     Mã nhật ký gợi ý
     * @param productId Mã sản phẩm được nhấp
     */
    public void logClick(int userId, int logId, int productId) {
        if (logId > 0 && productId > 0) {
            try {
                recommendationLogDAO.updateClickedProduct(logId, productId);
            } catch (Exception e) {
                System.err.println("[RecommendationService] Lỗi khi cập nhật sản phẩm được click: " + e.getMessage());
            }
        }
    }
}
