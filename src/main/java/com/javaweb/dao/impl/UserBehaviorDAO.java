package com.javaweb.dao.impl;

import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.javaweb.dao.IUserBehaviorDAO;
import com.javaweb.model.UserBehaviorModel;

@Repository
public class UserBehaviorDAO implements IUserBehaviorDAO {

    private UserBehaviorModel mapRow(ResultSet rs) throws SQLException {
        UserBehaviorModel model = new UserBehaviorModel();
        model.setBehaviorId(rs.getInt("behavior_id"));
        model.setUserId(rs.getInt("user_id"));
        model.setProductId(rs.getInt("product_id"));
        model.setBehaviorType(rs.getString("behavior_type"));
        model.setBehaviorValue(rs.getString("behavior_value"));
        model.setCreatedAt(rs.getTimestamp("created_at"));
        return model;
    }

    @Override
    public void insert(UserBehaviorModel behavior) {
        String sql = "INSERT INTO user_behaviors (user_id, product_id, behavior_type, behavior_value) "
                   + "VALUES (?, ?, ?, ?)";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, behavior.getUserId());
                ps.setInt(2, behavior.getProductId());
                ps.setString(3, behavior.getBehaviorType());
                ps.setString(4, behavior.getBehaviorValue());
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
    public List<UserBehaviorModel> findByUserId(int userId) {
        List<UserBehaviorModel> list = new ArrayList<>();
        String sql = "SELECT behavior_id, user_id, product_id, behavior_type, behavior_value, created_at "
                   + "FROM user_behaviors WHERE user_id = ? ORDER BY created_at DESC";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                rs = ps.executeQuery();
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
        return list;
    }

    @Override
    public List<UserBehaviorModel> findByProductId(int productId) {
        List<UserBehaviorModel> list = new ArrayList<>();
        String sql = "SELECT behavior_id, user_id, product_id, behavior_type, behavior_value, created_at "
                   + "FROM user_behaviors WHERE product_id = ? ORDER BY created_at DESC";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, productId);
                rs = ps.executeQuery();
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
        return list;
    }

    @Override
    public List<Integer> findMostViewedProductIds(int limit) {
        List<Integer> productIds = new ArrayList<>();
        String sql = "SELECT product_id, COUNT(*) AS view_count "
                   + "FROM user_behaviors "
                   + "WHERE behavior_type = 'view' "
                   + "GROUP BY product_id "
                   + "ORDER BY view_count DESC "
                   + "LIMIT ?";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, limit);
                rs = ps.executeQuery();
                while (rs.next()) {
                    productIds.add(rs.getInt("product_id"));
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
        return productIds;
    }

    @Override
    public List<Integer> findProductIdsByUserBehavior(int userId, String behaviorType) {
        List<Integer> productIds = new ArrayList<>();
        String sql = "SELECT DISTINCT product_id "
                   + "FROM user_behaviors "
                   + "WHERE user_id = ? AND behavior_type = ? "
                   + "ORDER BY created_at DESC";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setString(2, behaviorType);
                rs = ps.executeQuery();
                while (rs.next()) {
                    productIds.add(rs.getInt("product_id"));
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
        return productIds;
    }

    @Override
    public Map<Integer, Integer> getUserProductInteractionMatrix() {
        Map<Integer, Integer> matrix = new HashMap<>();
        String sql = "SELECT user_id, product_id, "
                   + "SUM(CASE behavior_type "
                   + "    WHEN 'view' THEN 1 "
                   + "    WHEN 'add_to_cart' THEN 2 "
                   + "    WHEN 'wishlist' THEN 2 "
                   + "    WHEN 'review' THEN 3 "
                   + "    WHEN 'purchase' THEN 5 "
                   + "    ELSE 1 END) AS score "
                   + "FROM user_behaviors "
                   + "GROUP BY user_id, product_id";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                rs = ps.executeQuery();
                while (rs.next()) {
                    int userId = rs.getInt("user_id");
                    int productId = rs.getInt("product_id");
                    int score = rs.getInt("score");
                    int key = userId * 100000 + productId;
                    matrix.put(key, score);
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
        return matrix;
    }
}
