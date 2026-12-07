package com.javaweb.dao.impl;

import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.javaweb.dao.IAIChatHistoryDAO;
import com.javaweb.model.AIChatMessageModel;

@Repository
public class AIChatHistoryDAO implements IAIChatHistoryDAO {

    private AIChatMessageModel mapRow(ResultSet rs) throws SQLException {
        AIChatMessageModel model = new AIChatMessageModel();
        model.setChatId(rs.getInt("chat_id"));
        model.setUserId(rs.getInt("user_id"));
        model.setSessionId(rs.getString("session_id"));
        model.setMessageRole(rs.getString("message_role"));
        model.setMessageContent(rs.getString("message_content"));
        model.setRecommendedProducts(rs.getString("recommended_products"));
        model.setCreatedAt(rs.getTimestamp("created_at"));
        return model;
    }

    @Override
    public void insert(AIChatMessageModel message) {
        String sql = "INSERT INTO ai_chat_history (user_id, session_id, message_role, "
                   + "message_content, recommended_products) "
                   + "VALUES (?, ?, ?, ?, ?)";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, message.getUserId());
                ps.setString(2, message.getSessionId());
                ps.setString(3, message.getMessageRole());
                ps.setString(4, message.getMessageContent());
                ps.setString(5, message.getRecommendedProducts());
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
    public List<AIChatMessageModel> findBySessionId(String sessionId) {
        List<AIChatMessageModel> list = new ArrayList<>();
        String sql = "SELECT chat_id, user_id, session_id, message_role, message_content, "
                   + "recommended_products, created_at "
                   + "FROM ai_chat_history WHERE session_id = ? ORDER BY created_at ASC";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setString(1, sessionId);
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
    public List<AIChatMessageModel> findRecentByUserId(int userId, int limit) {
        List<AIChatMessageModel> list = new ArrayList<>();
        // Lấy các tin nhắn gần nhất và sắp xếp lại theo thời gian tăng dần để hiển thị đúng dòng thời gian hội thoại
        String sql = "SELECT * FROM ("
                   + "  SELECT chat_id, user_id, session_id, message_role, message_content, "
                   + "         recommended_products, created_at "
                   + "  FROM ai_chat_history WHERE user_id = ? ORDER BY chat_id DESC LIMIT ?"
                   + ") AS sub ORDER BY chat_id ASC";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setInt(2, limit);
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
}
