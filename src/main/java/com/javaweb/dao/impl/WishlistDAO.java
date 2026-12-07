package com.javaweb.dao.impl;

import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.javaweb.dao.IWishlistDAO;
import com.javaweb.model.ProductModel;

@Repository
public class WishlistDAO implements IWishlistDAO {

    @Override
    public void insert(int userId, int productId) {
        String sql = "INSERT IGNORE INTO wishlists (user_id, product_id) VALUES (?, ?)";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setInt(2, productId);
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
    public void delete(int userId, int productId) {
        String sql = "DELETE FROM wishlists WHERE user_id = ? AND product_id = ?";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setInt(2, productId);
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
    public List<ProductModel> findByUserId(int userId) {
        List<ProductModel> list = new ArrayList<>();
        String sql = "SELECT p.* FROM products p "
                   + "INNER JOIN wishlists w ON p.product_id = w.product_id "
                   + "WHERE w.user_id = ? ORDER BY w.created_at DESC";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                rs = ps.executeQuery();
                while (rs.next()) {
                    ProductModel p = new ProductModel();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setProductDescription(rs.getString("product_description"));
                    p.setProductPrice(rs.getInt("product_price"));
                    p.setProductQuantity(rs.getInt("product_quantity"));
                    p.setProductSoldQuantity(rs.getInt("product_sold_quantity"));
                    p.setProductImage(rs.getString("product_image"));
                    p.setCategoryId(rs.getInt("category_id"));
                    try { p.setProductBrand(rs.getString("product_brand")); } catch (SQLException ignored) {}
                    try { p.setProductOrigin(rs.getString("product_origin")); } catch (SQLException ignored) {}
                    try { p.setDiscountPercent(rs.getInt("discount_percent")); } catch (SQLException ignored) {}
                    try { p.setActive(rs.getBoolean("is_active")); } catch (SQLException ignored) {}
                    list.add(p);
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
    public boolean exists(int userId, int productId) {
        String sql = "SELECT 1 FROM wishlists WHERE user_id = ? AND product_id = ? LIMIT 1";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setInt(2, productId);
                rs = ps.executeQuery();
                if (rs.next()) {
                    return true;
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
        return false;
    }
}
