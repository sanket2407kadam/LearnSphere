package com.sksolution.learnsphere.admin.controller;

import com.sksolution.learnsphere.entity.Payment;
import com.sksolution.learnsphere.repository.PaymentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminPaymentController {

    @Autowired
    private PaymentRepository paymentRepository;

    // 🔹 View all payments
    @GetMapping("/payments")
    public String viewPayments(Model model) {
        List<Payment> payments = paymentRepository.findAll();
        model.addAttribute("payments", payments);
        return "admin-payments"; // JSP: /WEB-INF/views/admin/admin-payments.jsp
    }

    // 🔹 View payment details
    @GetMapping("/payments/{id}")
    public String viewPaymentDetails(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        Payment payment = paymentRepository.findById(id).orElse(null);
        if (payment == null) {
            redirectAttributes.addFlashAttribute("error", "Payment record not found.");
            return "redirect:/admin/payments";
        }
        model.addAttribute("payment", payment);
        return "admin-payment-details"; // JSP: /WEB-INF/views/admin/admin-payment-details.jsp
    }

    // 🔹 Delete payment record
    @GetMapping("/delete-payment/{id}")
    public String deletePayment(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        if (paymentRepository.existsById(id)) {
            paymentRepository.deleteById(id);
            redirectAttributes.addFlashAttribute("success", "Payment record deleted successfully!");
        } else {
            redirectAttributes.addFlashAttribute("error", "Payment record not found.");
        }
        return "redirect:/admin/payments"; // ✅ Correct URL
    }
}
