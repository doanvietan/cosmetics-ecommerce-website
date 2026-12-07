package com.javaweb.controller.web;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.ICartDAO;
import com.javaweb.dao.IOrderDAO;
import com.javaweb.dao.IOrderItemDAO;
import com.javaweb.dao.IPaymentDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IProductInCartDAO;
import com.javaweb.dao.IUserDAO;
import com.javaweb.dto.ProductInCartDTO;
import com.javaweb.service.payment.BankPaymentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CheckoutController {

    @Autowired
    private IUserDAO userDAO;

    @Autowired
    private IProductInCartDAO productInCartDAO;

    @Autowired
    private IOrderDAO orderDAO;

    @Autowired
    private IOrderItemDAO orderItemDAO;

    @Autowired
    private IPaymentDAO paymentDAO;

    @Autowired
    private ICartDAO cartDAO;

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private BankPaymentService bankPaymentService;

    @GetMapping("/checkout")
    public String showCheckout(HttpSession session, Model model) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId != null) {
            model.addAttribute("User", userDAO.findById(userId));
            model.addAttribute("ProductInCart", productInCartDAO.getProductsInCart(userId));
            model.addAttribute("bankName", bankPaymentService.getBankName());
            model.addAttribute("bankId", bankPaymentService.getBankId());
            model.addAttribute("accountNo", bankPaymentService.getAccountNo());
            model.addAttribute("accountName", bankPaymentService.getAccountName());
            return "web/checkout";
        }
        return "redirect:/login";
    }

    @PostMapping("/checkout")
    public String processCheckout(@RequestParam(value = "payment-method", defaultValue = "cash") String paymentMethod,
                                  HttpSession session) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId == null) {
            return "redirect:/login";
        }

        List<ProductInCartDTO> cartItems = productInCartDAO.getProductsInCart(userId);
        if (cartItems == null || cartItems.isEmpty()) {
            return "redirect:/cart";
        }

        long totalAmount = 0;
        for (ProductInCartDTO item : cartItems) {
            totalAmount += (long) item.getCartQuantity() * item.getProduct().getProductPrice();
        }

        boolean isBankTransfer = "bank".equalsIgnoreCase(paymentMethod) || "BANK_QR".equalsIgnoreCase(paymentMethod);
        String initialOrderStatus = isBankTransfer ? "pending_payment" : "processing";
        String storedOrderMethod = isBankTransfer ? "bank" : "cash";

        int orderId = orderDAO.insertOrder(userId, totalAmount, storedOrderMethod, initialOrderStatus);

        for (ProductInCartDTO item : cartItems) {
            orderItemDAO.insertOrderItem(orderId, item.getProduct().getProductId(), item.getCartQuantity(), item.getProduct().getProductPrice());
            productDAO.updateProductQuantity(item.getProduct().getProductId(), item.getCartQuantity());
        }

        // Lưu bản ghi vào bảng payments để theo dõi và đối soát tự động
        paymentDAO.insertPayment(orderId, totalAmount, isBankTransfer ? "BANK_QR" : "COD", "pending");
        cartDAO.clearCart(userId);

        if (isBankTransfer) {
            return "redirect:/payment/bank?orderId=" + orderId;
        }
        return "redirect:/order";
    }
}
