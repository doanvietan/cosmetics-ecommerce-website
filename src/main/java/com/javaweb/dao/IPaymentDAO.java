package com.javaweb.dao;

import com.javaweb.model.PaymentModel;

public interface IPaymentDAO {
    int insertPayment(int orderId, long amount, String paymentMethod, String status);
    PaymentModel findByOrderId(int orderId);
    boolean updateStatusByOrderId(int orderId, String status);
}
