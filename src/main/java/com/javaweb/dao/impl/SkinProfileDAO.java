package com.javaweb.dao.impl;

import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.javaweb.dao.ISkinProfileDAO;
import com.javaweb.model.SkinProfileModel;

@Repository
public class SkinProfileDAO implements ISkinProfileDAO {

    @Override
    public SkinProfileModel findByUserId(int userId) {
        SkinProfileModel profile = null;
        String sql = "SELECT profile_id, user_id, skin_type, skin_concerns, age_range, "
                   + "budget_range, allergies, preferences, created_at, updated_at "
                   + "FROM skin_profiles WHERE user_id = ?";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                rs = ps.executeQuery();
                if (rs.next()) {
                    profile = new SkinProfileModel();
                    profile.setProfileId(rs.getInt("profile_id"));
                    profile.setUserId(rs.getInt("user_id"));
                    profile.setSkinType(rs.getString("skin_type"));
                    profile.setSkinConcerns(rs.getString("skin_concerns"));
                    profile.setAgeRange(rs.getString("age_range"));
                    profile.setBudgetRange(rs.getString("budget_range"));
                    profile.setAllergies(rs.getString("allergies"));
                    profile.setPreferences(rs.getString("preferences"));
                    profile.setCreatedAt(rs.getTimestamp("created_at"));
                    profile.setUpdatedAt(rs.getTimestamp("updated_at"));
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
        return profile;
    }

    @Override
    public void insert(SkinProfileModel profile) {
        String sql = "INSERT INTO skin_profiles (user_id, skin_type, skin_concerns, "
                   + "age_range, budget_range, allergies, preferences) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, profile.getUserId());
                ps.setString(2, profile.getSkinType());
                ps.setString(3, profile.getSkinConcerns());
                ps.setString(4, profile.getAgeRange());
                ps.setString(5, profile.getBudgetRange());
                ps.setString(6, profile.getAllergies());
                ps.setString(7, profile.getPreferences());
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
    public void update(SkinProfileModel profile) {
        String sql = "UPDATE skin_profiles SET skin_type = ?, skin_concerns = ?, "
                   + "age_range = ?, budget_range = ?, allergies = ?, preferences = ? "
                   + "WHERE user_id = ?";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setString(1, profile.getSkinType());
                ps.setString(2, profile.getSkinConcerns());
                ps.setString(3, profile.getAgeRange());
                ps.setString(4, profile.getBudgetRange());
                ps.setString(5, profile.getAllergies());
                ps.setString(6, profile.getPreferences());
                ps.setInt(7, profile.getUserId());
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
