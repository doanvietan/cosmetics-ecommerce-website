package com.javaweb.dao.impl;

import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.javaweb.dao.IProductAttributeDAO;
import com.javaweb.model.ProductAttributeModel;

@Repository
public class ProductAttributeDAO implements IProductAttributeDAO {

    private ProductAttributeModel mapRow(ResultSet rs) throws SQLException {
        ProductAttributeModel model = new ProductAttributeModel();
        model.setAttributeId(rs.getInt("attribute_id"));
        model.setProductId(rs.getInt("product_id"));
        model.setSkinTypes(rs.getString("skin_types"));
        model.setSkinConcerns(rs.getString("skin_concerns"));
        model.setIngredients(rs.getString("ingredients"));
        model.setIngredientKeywords(rs.getString("ingredient_keywords"));
        model.setUsageInstructions(rs.getString("usage_instructions"));
        model.setAgeSuitable(rs.getString("age_suitable"));
        model.setBrand(rs.getString("brand"));
        model.setOriginCountry(rs.getString("origin_country"));
        model.setProductType(rs.getString("product_type"));
        model.setTags(rs.getString("tags"));
        return model;
    }

    @Override
    public ProductAttributeModel findByProductId(int productId) {
        ProductAttributeModel attribute = null;
        String sql = "SELECT * FROM product_attributes WHERE product_id = ?";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, productId);
                rs = ps.executeQuery();
                if (rs.next()) {
                    attribute = mapRow(rs);
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
        return attribute;
    }

    @Override
    public List<ProductAttributeModel> findAll() {
        List<ProductAttributeModel> list = new ArrayList<>();
        String sql = "SELECT * FROM product_attributes";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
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
    public void insert(ProductAttributeModel attr) {
        String sql = "INSERT INTO product_attributes (product_id, skin_types, skin_concerns, "
                   + "ingredients, ingredient_keywords, usage_instructions, age_suitable, "
                   + "brand, origin_country, product_type, tags) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setInt(1, attr.getProductId());
                ps.setString(2, attr.getSkinTypes());
                ps.setString(3, attr.getSkinConcerns());
                ps.setString(4, attr.getIngredients());
                ps.setString(5, attr.getIngredientKeywords());
                ps.setString(6, attr.getUsageInstructions());
                ps.setString(7, attr.getAgeSuitable());
                ps.setString(8, attr.getBrand());
                ps.setString(9, attr.getOriginCountry());
                ps.setString(10, attr.getProductType());
                ps.setString(11, attr.getTags());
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
    public void update(ProductAttributeModel attr) {
        String sql = "UPDATE product_attributes SET skin_types = ?, skin_concerns = ?, "
                   + "ingredients = ?, ingredient_keywords = ?, usage_instructions = ?, "
                   + "age_suitable = ?, brand = ?, origin_country = ?, product_type = ?, tags = ? "
                   + "WHERE product_id = ?";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setString(1, attr.getSkinTypes());
                ps.setString(2, attr.getSkinConcerns());
                ps.setString(3, attr.getIngredients());
                ps.setString(4, attr.getIngredientKeywords());
                ps.setString(5, attr.getUsageInstructions());
                ps.setString(6, attr.getAgeSuitable());
                ps.setString(7, attr.getBrand());
                ps.setString(8, attr.getOriginCountry());
                ps.setString(9, attr.getProductType());
                ps.setString(10, attr.getTags());
                ps.setInt(11, attr.getProductId());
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
    public List<ProductAttributeModel> findBySkinType(String skinType) {
        List<ProductAttributeModel> list = new ArrayList<>();
        String sql = "SELECT * FROM product_attributes WHERE skin_types LIKE ? OR skin_types LIKE '%all%'";
        Connection conn = DatabaseDAO.getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        if (conn != null) {
            try {
                ps = conn.prepareStatement(sql);
                ps.setString(1, "%" + skinType + "%");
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
