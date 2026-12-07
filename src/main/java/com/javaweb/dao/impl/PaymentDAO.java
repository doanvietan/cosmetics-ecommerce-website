package com.javaweb.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import org.springframework.stereotype.Repository;

import com.javaweb.dao.IPaymentDAO;
import com.javaweb.model.PaymentModel;

@Repository
public class PaymentDAO implements IPaymentDAO {

    @Override
    public int insertPayment(int orderId, long amount, String paymentMethod, String status) {
        int paymentId = 0;
        String sql = "INSERT INTO payments (order_id, payment_date, amount, payment_method, status) VALUES (?, NOW(), ?, ?, ?)";
        try (Connection conn = DatabaseDAO.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, orderId);
            ps.setLong(2, amount);
            ps.setString(3, paymentMethod);
            ps.setString(4, status);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    paymentId = rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return paymentId;
    }

    @Override
    public PaymentModel findByOrderId(int orderId) {
        String sql = "SELECT payments_id, order_id, payment_date, amount, payment_method, status "
                   + "FROM payments WHERE order_id = ? ORDER BY payments_id DESC LIMIT 1";
        try (Connection conn = DatabaseDAO.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    PaymentModel payment = new PaymentModel();
                    payment.setPaymentId(rs.getInt("payments_id"));
                    payment.setOrderId(rs.getInt("order_id"));
                    payment.setPaymentDate(rs.getTimestamp("payment_date"));
                    payment.setAmount(rs.getLong("amount"));
                    payment.setPaymentMethod(rs.getString("payment_method"));
                    payment.setStatus(rs.getString("status"));
                    return payment;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean updateStatusByOrderId(int orderId, String status) {
        String sql = "UPDATE payments SET status = ?, payment_date = NOW() WHERE order_id = ?";
        try (Connection conn = DatabaseDAO.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
