package com.javaweb.controller.web;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.IOrderDAO;
import com.javaweb.dao.IPaymentDAO;
import com.javaweb.model.OrderModel;
import com.javaweb.model.PaymentModel;
import com.javaweb.service.payment.BankPaymentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class PaymentController {

    @Autowired
    private IOrderDAO orderDAO;

    @Autowired
    private IPaymentDAO paymentDAO;

    @Autowired
    private BankPaymentService bankPaymentService;

    @GetMapping("/payment/bank")
    public String showBankPaymentPage(@RequestParam("orderId") int orderId,
                                      HttpSession session,
                                      Model model) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        String userRole = (session != null) ? (String) session.getAttribute("userRole") : null;
        if (userId == null) {
            return "redirect:/login";
        }

        OrderModel order = orderDAO.findById(orderId);
        if (order == null || (order.getUserId() != userId && !"admin".equalsIgnoreCase(userRole))) {
            return "redirect:/order";
        }

        PaymentModel payment = paymentDAO.findByOrderId(orderId);
        boolean isPaid = (payment != null && "success".equalsIgnoreCase(payment.getStatus()))
                || (!"pending_payment".equalsIgnoreCase(order.getStatus()) && !"canceled".equalsIgnoreCase(order.getStatus()));

        String transferContent = bankPaymentService.buildTransferContent(orderId);
        String qrUrl = bankPaymentService.buildVietQrUrl(orderId, order.getTotalAmount());

        model.addAttribute("order", order);
        model.addAttribute("payment", payment);
        model.addAttribute("isPaid", isPaid);
        model.addAttribute("qrUrl", qrUrl);
        model.addAttribute("transferContent", transferContent);
        model.addAttribute("bankId", bankPaymentService.getBankId());
        model.addAttribute("bankName", bankPaymentService.getBankName());
        model.addAttribute("accountNo", bankPaymentService.getAccountNo());
        model.addAttribute("accountName", bankPaymentService.getAccountName());
        model.addAttribute("demoEnabled", bankPaymentService.isDemoEnabled());

        return "web/payment-bank";
    }
}
