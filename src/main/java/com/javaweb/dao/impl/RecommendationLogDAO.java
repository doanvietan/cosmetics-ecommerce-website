package com.javaweb.dao.impl;

import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Types;

import com.javaweb.dao.IRecommendationLogDAO;
import com.javaweb.model.RecommendationLogModel;

@Repository
public class RecommendationLogDAO implements IRecommendationLogDAO {

    @Override
    public void insert(RecommendationLogModel log) {
        String sql = "INSERT INTO recommendations_log (user_id, recommendation_type, "
                   + "recommended_product_ids, context, clicked_product_id) "
                   + "VALUES (?, ?, ?, ?, ?)";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, log.getUserId());
                ps.setString(2, log.getRecommendationType());
                ps.setString(3, log.getRecommendedProductIds());
                ps.setString(4, log.getContext());
                if (log.getClickedProductId() > 0) {
                    ps.setInt(5, log.getClickedProductId());
                } else {
                    ps.setNull(5, Types.INTEGER);
                }
                ps.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
    }

    @Override
    public void updateClickedProduct(int logId, int productId) {
        String sql = "UPDATE recommendations_log SET clicked_product_id = ? WHERE log_id = ?";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, productId);
                ps.setInt(2, logId);
                ps.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
    }
}
