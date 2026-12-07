package com.javaweb.controller.api;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.javaweb.dao.IOrderDAO;
import com.javaweb.model.OrderModel;
import com.javaweb.service.payment.BankPaymentService;

import jakarta.servlet.http.HttpSession;

/**
 * REST API xử lý kiểm tra trạng thái thanh toán real-time, nhận Webhook từ SePay/Casso và giả lập demo trên localhost.
 */
@RestController
@RequestMapping("/api/payment")
public class PaymentWebhookController {

    @Autowired
    private BankPaymentService bankPaymentService;

    @Autowired
    private IOrderDAO orderDAO;

    /**
     * Frontend polling endpoint: kiểm tra đơn hàng đã nhận được tiền chuyển khoản hay chưa
     */
    @GetMapping("/status")
    public ResponseEntity<?> checkPaymentStatus(@RequestParam("orderId") int orderId, HttpSession session) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        String userRole = (session != null) ? (String) session.getAttribute("userRole") : null;
        if (userId == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("success", false, "message", "Vui lòng đăng nhập!"));
        }

        OrderModel order = orderDAO.findById(orderId);
        if (order == null) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("success", false, "message", "Không tìm thấy đơn hàng!"));
        }
        if (order.getUserId() != userId && !"admin".equalsIgnoreCase(userRole)) {
            return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("success", false, "message", "Bạn không có quyền xem đơn hàng này!"));
        }

        return ResponseEntity.ok(bankPaymentService.getOrderPaymentStatus(order));
    }

    /**
     * Webhook chính thức cho SePay và Casso khi tài khoản ngân hàng có biến động số dư tiền vào.
     * - SePay gửi Header: Authorization: Apikey <payment.webhook.api-key>
     *   Body JSON: { "content": "THEFACE35", "transferAmount": 95000, "transferType": "in", ... }
     * - Casso gửi Header: Secure-Token: <payment.webhook.api-key>
     *   Body JSON: { "data": [ { "description": "THEFACE35", "amount": 95000 } ] }
     */
    @PostMapping({"/webhook/sepay", "/webhook"})
    public ResponseEntity<?> handleBankWebhook(
            @RequestHeader(value = "Authorization", required = false) String authHeader,
            @RequestHeader(value = "Secure-Token", required = false) String secureToken,
            @RequestHeader(value = "X-API-Key", required = false) String xApiKey,
            @RequestBody(required = false) Map<String, Object> payload) {

        if (!bankPaymentService.verifyWebhookApiKey(authHeader, secureToken, xApiKey)) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("success", false, "message", "Invalid Webhook API Key"));
        }

        if (payload == null || payload.isEmpty()) {
            return ResponseEntity.badRequest()
                    .body(Map.of("success", false, "message", "Empty webhook payload"));
        }

        // Hỗ trợ định dạng Casso (payload chứa mảng "data")
        if (payload.get("data") instanceof List<?> rawList) {
            List<Map<String, Object>> results = new ArrayList<>();
            for (Object obj : rawList) {
                if (obj instanceof Map<?, ?> item) {
                    String desc = item.get("description") != null ? String.valueOf(item.get("description")) : "";
                    long amount = parseLongAmount(item.get("amount"));
                    if (amount > 0) {
                        Integer orderId = bankPaymentService.extractOrderIdFromContent(desc);
                        if (orderId != null) {
                            results.add(bankPaymentService.confirmBankTransfer(orderId, amount, "Casso Webhook"));
                        }
                    }
                }
            }
            return ResponseEntity.ok(Map.of("success", true, "processed", results.size(), "results", results));
        }

        // Hỗ trợ định dạng chuẩn SePay
        String transferType = payload.get("transferType") != null ? String.valueOf(payload.get("transferType")) : "in";
        if (!"in".equalsIgnoreCase(transferType)) {
            return ResponseEntity.ok(Map.of("success", true, "ignored", true, "message", "Bỏ qua giao dịch tiền ra"));
        }

        String content = "";
        if (payload.get("content") != null) {
            content = String.valueOf(payload.get("content"));
        } else if (payload.get("description") != null) {
            content = String.valueOf(payload.get("description"));
        }

        long amount = parseLongAmount(payload.get("transferAmount") != null ? payload.get("transferAmount") : payload.get("amount"));
        Integer orderId = bankPaymentService.extractOrderIdFromContent(content);

        if (orderId == null) {
            return ResponseEntity.ok(Map.of(
                    "success", true,
                    "ignored", true,
                    "message", "Không tìm thấy mã đơn hàng hợp lệ trong nội dung chuyển khoản: " + content
            ));
        }

        Map<String, Object> result = bankPaymentService.confirmBankTransfer(orderId, amount, "SePay Webhook");
        return ResponseEntity.ok(result);
    }

    /**
     * Endpoint giả lập Webhook SePay trên môi trường localhost để demo đồ án
     * (Chỉ bật khi payment.demo.enabled=true trong application.properties)
     */
    @PostMapping("/simulate")
    public ResponseEntity<?> simulatePayment(@RequestBody(required = false) Map<String, Object> body,
                                             @RequestParam(value = "orderId", required = false) Integer orderIdParam,
                                             HttpSession session) {
        if (!bankPaymentService.isDemoEnabled()) {
            return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("success", false, "message", "Chế độ giả lập thanh toán đang tắt!"));
        }

        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        String userRole = (session != null) ? (String) session.getAttribute("userRole") : null;
        if (userId == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("success", false, "message", "Vui lòng đăng nhập!"));
        }

        Integer orderId = orderIdParam;
        if (orderId == null && body != null && body.get("orderId") != null) {
            orderId = (int) parseLongAmount(body.get("orderId"));
        }
        if (orderId == null || orderId <= 0) {
            return ResponseEntity.badRequest()
                    .body(Map.of("success", false, "message", "Thiếu mã đơn hàng hợp lệ!"));
        }

        OrderModel order = orderDAO.findById(orderId);
        if (order == null) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("success", false, "message", "Không tìm thấy đơn hàng!"));
        }
        if (order.getUserId() != userId && !"admin".equalsIgnoreCase(userRole)) {
            return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("success", false, "message", "Bạn không có quyền thao tác trên đơn hàng này!"));
        }

        Map<String, Object> res = bankPaymentService.confirmBankTransfer(
                orderId,
                order.getTotalAmount(),
                "Demo Localhost Simulation"
        );
        return ResponseEntity.ok(res);
    }

    private long parseLongAmount(Object val) {
        if (val == null) return 0L;
        if (val instanceof Number num) {
            return num.longValue();
        }
        try {
            return (long) Double.parseDouble(String.valueOf(val).trim());
        } catch (Exception e) {
            return 0L;
        }
    }
}
