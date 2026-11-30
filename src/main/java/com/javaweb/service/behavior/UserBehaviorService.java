package com.javaweb.service.behavior;
import org.springframework.stereotype.Service;


import org.springframework.beans.factory.annotation.Autowired;

import com.javaweb.dao.IUserBehaviorDAO;
import com.javaweb.model.UserBehaviorModel;
import com.javaweb.util.ConfigUtil;

/**
 * Service theo dõi và ghi nhận các hành vi của người dùng (xem sản phẩm, thêm vào giỏ, yêu thích, v.v.)
 */
@Service
public class UserBehaviorService {

    @Autowired
    private IUserBehaviorDAO userBehaviorDAO;

    /**
     * Ghi nhận một hành vi tương tác của người dùng đối với sản phẩm
     *
     * @param userId       ID người dùng
     * @param productId    ID sản phẩm
     * @param behaviorType Loại hành vi: 'view', 'add_to_cart', 'purchase', 'review', 'search', 'wishlist'
     * @param value        Giá trị bổ sung (ví dụ từ khóa tìm kiếm, đánh giá sao, thời gian lưu lại)
     */
    public void trackBehavior(int userId, int productId, String behaviorType, String value) {
        boolean isTrackingEnabled = ConfigUtil.getBoolean("behavior.tracking.enabled", true);
        if (!isTrackingEnabled) {
            return;
        }

        if (userId <= 0 || productId <= 0 || behaviorType == null || behaviorType.trim().isEmpty()) {
            return;
        }

        try {
            UserBehaviorModel behavior = new UserBehaviorModel(
                    userId,
                    productId,
                    behaviorType.trim().toLowerCase(),
                    value != null ? value.trim() : null
            );
            userBehaviorDAO.insert(behavior);
        } catch (Exception e) {
            System.err.println("[UserBehaviorService] Lỗi khi ghi nhận hành vi: " + e.getMessage());
        }
    }
}
