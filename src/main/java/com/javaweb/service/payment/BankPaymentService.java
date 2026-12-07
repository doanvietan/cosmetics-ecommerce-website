package com.javaweb.service.payment;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import com.javaweb.dao.IOrderDAO;
import com.javaweb.dao.IPaymentDAO;
import com.javaweb.model.OrderModel;
import com.javaweb.model.PaymentModel;

/**
 * Dịch vụ tạo mã VietQR động và đối soát giao dịch chuyển khoản ngân hàng tự động (tương thích SePay / Casso Webhook).
 */
@Service
public class BankPaymentService {

    @Value("${payment.bank.id:MB}")
    private String bankId;

    @Value("${payment.bank.name:MB Bank (Ngân hàng Quân Đội)}")
    private String bankName;

    @Value("${payment.bank.account-no:0868421280}")
    private String accountNo;

    @Value("${payment.bank.account-name:THEFACE COSMETICS}")
    private String accountName;

    @Value("${payment.vietqr.template:compact2}")
    private String vietqrTemplate;

    @Value("${payment.transfer.prefix:THEFACE}")
    private String transferPrefix;

    @Value("${payment.webhook.api-key:YOUR_SEPAY_WEBHOOK_API_KEY}")
    private String webhookApiKey;

    @Value("${payment.demo.enabled:true}")
    private boolean demoEnabled;

    @Autowired
    private IOrderDAO orderDAO;

    @Autowired
    private IPaymentDAO paymentDAO;

    public String getBankId() {
        return bankId;
    }

    public String getBankName() {
        return bankName;
    }

    public String getAccountNo() {
        return accountNo;
    }

    public String getAccountName() {
        return accountName;
    }

    public String getTransferPrefix() {
        return transferPrefix;
    }

    public boolean isDemoEnabled() {
        return demoEnabled;
    }

    /**
     * Sinh nội dung chuyển khoản chuẩn duy nhất cho đơn hàng (VD: THEFACE35)
     */
    public String buildTransferContent(int orderId) {
        return transferPrefix.trim().toUpperCase() + orderId;
    }

    /**
     * Sinh URL ảnh VietQR chính thức từ VietQR.io API (tự động điền sẵn số tiền & nội dung chuyển khoản)
     */
    public String buildVietQrUrl(int orderId, long amount) {
        String content = buildTransferContent(orderId);
        String encodedContent = URLEncoder.encode(content, StandardCharsets.UTF_8).replace("+", "%20");
        String encodedAccName = URLEncoder.encode(accountName.trim(), StandardCharsets.UTF_8).replace("+", "%20");
        return String.format(
                "https://img.vietqr.io/image/%s-%s-%s.png?amount=%d&addInfo=%s&accountName=%s",
                bankId.trim(),
                accountNo.trim(),
                vietqrTemplate.trim(),
                amount,
                encodedContent,
                encodedAccName
        );
    }

    /**
     * Xác thực API Key trong Header của Webhook (hỗ trợ SePay "Apikey <key>", Bearer, Secure-Token, X-API-Key)
     */
    public boolean verifyWebhookApiKey(String authHeader, String secureToken, String xApiKey) {
        if (webhookApiKey == null || webhookApiKey.trim().isEmpty()) {
            return false;
        }
        String candidate = null;
        if (authHeader != null && !authHeader.trim().isEmpty()) {
            String trimmed = authHeader.trim();
            if (trimmed.regionMatches(true, 0, "Apikey ", 0, 7)) {
                candidate = trimmed.substring(7).trim();
            } else if (trimmed.regionMatches(true, 0, "Bearer ", 0, 7)) {
                candidate = trimmed.substring(7).trim();
            } else {
                candidate = trimmed;
            }
        } else if (secureToken != null && !secureToken.trim().isEmpty()) {
            candidate = secureToken.trim();
        } else if (xApiKey != null && !xApiKey.trim().isEmpty()) {
            candidate = xApiKey.trim();
        }

        if (candidate == null || candidate.isEmpty()) {
            return false;
        }
        return MessageDigest.isEqual(
                webhookApiKey.trim().getBytes(StandardCharsets.UTF_8),
                candidate.getBytes(StandardCharsets.UTF_8)
        );
    }

    /**
     * Trích xuất mã đơn hàng từ nội dung chuyển khoản ngân hàng (VD: "THEFACE35" hoặc "CK THEFACE 35")
     */
    public Integer extractOrderIdFromContent(String content) {
        if (content == null || content.trim().isEmpty()) {
            return null;
        }
        Pattern pattern = Pattern.compile("(?i)" + Pattern.quote(transferPrefix.trim()) + "\\s*#?(\\d+)");
        Matcher matcher = pattern.matcher(content);
        if (matcher.find()) {
            try {
                return Integer.parseInt(matcher.group(1));
            } catch (NumberFormatException ignored) {
            }
        }
        return null;
    }

    /**
     * Đối soát giao dịch và xác nhận thanh toán thành công cho đơn hàng
     */
    public Map<String, Object> confirmBankTransfer(int orderId, long receivedAmount, String sourceNote) {
        Map<String, Object> result = new HashMap<>();
        result.put("orderId", orderId);

        OrderModel order = orderDAO.findById(orderId);
        if (order == null) {
            result.put("success", false);
            result.put("message", "Không tìm thấy đơn hàng #" + orderId);
            return result;
        }

        if ("canceled".equalsIgnoreCase(order.getStatus())) {
            result.put("success", false);
            result.put("message", "Đơn hàng #" + orderId + " đã bị hủy.");
            return result;
        }

        PaymentModel existingPayment = paymentDAO.findByOrderId(orderId);
        if (existingPayment != null && "success".equalsIgnoreCase(existingPayment.getStatus())) {
            result.put("success", true);
            result.put("alreadyPaid", true);
            result.put("paid", true);
            result.put("orderStatus", order.getStatus());
            result.put("paymentStatus", "success");
            result.put("message", "Đơn hàng #" + orderId + " đã được thanh toán trước đó.");
            return result;
        }

        if (receivedAmount < order.getTotalAmount()) {
            result.put("success", false);
            result.put("message", "Số tiền chuyển khoản (" + receivedAmount + " VNĐ) nhỏ hơn tổng đơn hàng (" + order.getTotalAmount() + " VNĐ).");
            return result;
        }

        if (existingPayment == null) {
            paymentDAO.insertPayment(orderId, receivedAmount, "BANK_QR", "success");
        } else {
            paymentDAO.updateStatusByOrderId(orderId, "success");
        }

        if ("pending_payment".equalsIgnoreCase(order.getStatus()) || "pending".equalsIgnoreCase(order.getStatus())) {
            orderDAO.updateOrderStatus(orderId, "processing");
        }

        System.out.println("[BankPaymentService] Đã xác nhận thanh toán đơn #" + orderId
                + " | Số tiền: " + receivedAmount + " VNĐ | Nguồn: " + sourceNote);

        result.put("success", true);
        result.put("paid", true);
        result.put("orderStatus", "processing");
        result.put("paymentStatus", "success");
        result.put("amount", receivedAmount);
        result.put("message", "Xác nhận thanh toán thành công cho đơn hàng #" + orderId);
        return result;
    }

    /**
     * Trả về trạng thái thanh toán hiện tại của đơn hàng cho cơ chế Polling từ frontend
     */
    public Map<String, Object> getOrderPaymentStatus(OrderModel order) {
        PaymentModel payment = paymentDAO.findByOrderId(order.getOrderId());
        String paymentStatus = payment != null ? payment.getStatus() : "pending";
        boolean paid = "success".equalsIgnoreCase(paymentStatus)
                || ("bank".equalsIgnoreCase(order.getPaymentMethod()) && !"pending_payment".equalsIgnoreCase(order.getStatus()) && !"canceled".equalsIgnoreCase(order.getStatus()));

        Map<String, Object> map = new HashMap<>();
        map.put("success", true);
        map.put("orderId", order.getOrderId());
        map.put("orderStatus", order.getStatus());
        map.put("paymentStatus", paymentStatus);
        map.put("paid", paid);
        map.put("amount", order.getTotalAmount());
        map.put("transferContent", buildTransferContent(order.getOrderId()));
        return map;
    }
}
