package com.javaweb.dao.impl;

import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.javaweb.dao.IProductDAO;
import com.javaweb.model.ProductModel;

@Repository
public class ProductDAO implements IProductDAO{
	
	private ProductModel mapResultSetToProduct(ResultSet rs) throws SQLException {
		ProductModel product = new ProductModel();
		product.setProductId(rs.getInt("product_id"));
		product.setProductName(rs.getString("product_name"));
		product.setProductDescription(rs.getString("product_description"));
		product.setProductPrice(rs.getInt("product_price"));
		product.setProductQuantity(rs.getInt("product_quantity"));
		product.setProductSoldQuantity(rs.getInt("product_sold_quantity"));
		product.setProductImage(rs.getString("product_image"));
		product.setCategoryId(rs.getInt("category_id"));
		try {
			product.setProductBrand(rs.getString("product_brand"));
			product.setProductOrigin(rs.getString("product_origin"));
			product.setDiscountPercent(rs.getInt("discount_percent"));
			product.setActive(rs.getBoolean("is_active"));
		} catch (SQLException ignored) {
		}
		return product;
	}

	@Override
	public List<ProductModel> productFindAll() {
		List<ProductModel> results = new ArrayList<>();
		String sql = "SELECT * FROM products ORDER BY product_id DESC";
		try (Connection connection = DatabaseDAO.getConnection();
		     PreparedStatement statement = connection.prepareStatement(sql);
		     ResultSet resultSet = statement.executeQuery()) {
			while (resultSet.next()) {
				results.add(mapResultSetToProduct(resultSet));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return results;
	}

	@Override
	public ProductModel productFindById(int productId) {
		String sql = "SELECT * FROM products WHERE product_id = ?";
		try (Connection connection = DatabaseDAO.getConnection();
		     PreparedStatement statement = connection.prepareStatement(sql)) {
			statement.setInt(1, productId);
			try (ResultSet resultSet = statement.executeQuery()) {
				if (resultSet.next()) {
					return mapResultSetToProduct(resultSet);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	@Override
	public boolean productInsert(ProductModel product) {
		String sql = "INSERT INTO products (product_name, product_description, product_price, product_quantity, product_sold_quantity, product_image, category_id, product_brand, product_origin, discount_percent, is_active) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
		try (Connection connection = DatabaseDAO.getConnection();
		     PreparedStatement statement = connection.prepareStatement(sql)) {
			statement.setString(1, product.getProductName());
			statement.setString(2, product.getProductDescription());
			statement.setInt(3, product.getProductPrice());
			statement.setInt(4, product.getProductQuantity());
			statement.setInt(5, 0);
			statement.setString(6, product.getProductImage());
			statement.setInt(7, product.getCategoryId());
			statement.setString(8, product.getProductBrand());
			statement.setString(9, product.getProductOrigin());
			statement.setInt(10, product.getDiscountPercent());
			statement.setBoolean(11, product.isActive());
			return statement.executeUpdate() > 0;
		} catch (Exception e) {
			String fallbackSql = "INSERT INTO products (product_name, product_description, product_price, product_quantity, product_sold_quantity, product_image, category_id) VALUES (?, ?, ?, ?, ?, ?, ?)";
			try (Connection conn = DatabaseDAO.getConnection();
			     PreparedStatement stmt = conn.prepareStatement(fallbackSql)) {
				stmt.setString(1, product.getProductName());
				stmt.setString(2, product.getProductDescription());
				stmt.setInt(3, product.getProductPrice());
				stmt.setInt(4, product.getProductQuantity());
				stmt.setInt(5, 0);
				stmt.setString(6, product.getProductImage());
				stmt.setInt(7, product.getCategoryId());
				return stmt.executeUpdate() > 0;
			} catch (Exception ex) {
				ex.printStackTrace();
			}
		}
		return false;
	}

	@Override
	public boolean productUpdate(ProductModel product) {
		String sql = "UPDATE products SET product_name = ?, product_description = ?, product_price = ?, product_quantity = ?, product_sold_quantity = ?, product_image = ?, category_id = ?, product_brand = ?, product_origin = ?, discount_percent = ?, is_active = ? WHERE product_id = ?";
		try (Connection connection = DatabaseDAO.getConnection();
		     PreparedStatement statement = connection.prepareStatement(sql)) {
			statement.setString(1, product.getProductName());
			statement.setString(2, product.getProductDescription());
			statement.setInt(3, product.getProductPrice());
			statement.setInt(4, product.getProductQuantity());
			statement.setInt(5, product.getProductSoldQuantity());
			statement.setString(6, product.getProductImage());
			statement.setInt(7, product.getCategoryId());
			statement.setString(8, product.getProductBrand());
			statement.setString(9, product.getProductOrigin());
			statement.setInt(10, product.getDiscountPercent());
			statement.setBoolean(11, product.isActive());
			statement.setInt(12, product.getProductId());
			return statement.executeUpdate() > 0;
		} catch (Exception e) {
			String fallbackSql = "UPDATE products SET product_name = ?, product_description = ?, product_price = ?, product_quantity = ?, product_sold_quantity = ?, product_image = ?, category_id = ? WHERE product_id = ?";
			try (Connection conn = DatabaseDAO.getConnection();
			     PreparedStatement stmt = conn.prepareStatement(fallbackSql)) {
				stmt.setString(1, product.getProductName());
				stmt.setString(2, product.getProductDescription());
				stmt.setInt(3, product.getProductPrice());
				stmt.setInt(4, product.getProductQuantity());
				stmt.setInt(5, product.getProductSoldQuantity());
				stmt.setString(6, product.getProductImage());
				stmt.setInt(7, product.getCategoryId());
				stmt.setInt(8, product.getProductId());
				return stmt.executeUpdate() > 0;
			} catch (Exception ex) {
				ex.printStackTrace();
			}
		}
		return false;
	}
	@Override
	public boolean productDelete(int productId) {
	    String sql = "DELETE FROM products WHERE product_id = ?";
	    Connection connection = DatabaseDAO.getConnection();
	    PreparedStatement statement = null;

	    try {
	        connection.setAutoCommit(false);
	        statement = connection.prepareStatement(sql);
	        statement.setInt(1, productId);

	        int rowsDeleted = statement.executeUpdate();
	        connection.commit();

	        return rowsDeleted > 0;
	    } catch (Exception e) {
	        try {
	            if (connection != null) {
	                connection.rollback();
	            }
	        } catch (Exception rollbackEx) {
	            rollbackEx.printStackTrace();
	        }
	        e.printStackTrace();
	    } finally {
	        try { if (statement != null) statement.close(); } catch (Exception e) {}
	        try { if (connection != null) connection.close(); } catch (Exception e) {}
	    }

	    return false;
	}
	
	@Override
	public boolean updateProductQuantity(int productId, int quantitySold) {
		String sql = "UPDATE products " +
				"SET product_quantity = product_quantity - ?, " +
				"    product_sold_quantity = product_sold_quantity + ? " +
				"WHERE product_id = ? AND product_quantity >= ?";
	    try (Connection conn = DatabaseDAO.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, quantitySold);
			ps.setInt(2, quantitySold);
			ps.setInt(3, productId);
			ps.setInt(4, quantitySold);
	        int affectedRows = ps.executeUpdate();
	        return affectedRows > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}


	
}

