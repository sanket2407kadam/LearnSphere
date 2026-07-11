package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.entity.Payment;
import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.service.CourseService;
import com.sksolution.learnsphere.service.PaymentService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.time.format.DateTimeFormatter;

@Controller
public class PaymentController {

    @Autowired
    private CourseService courseService;

    @Autowired
    private PaymentService paymentService;

    // ================= SHOW PAYMENT PAGE =================
    @GetMapping("/payment")
    public String paymentPage(@RequestParam Long courseId, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        Course course = courseService.getCourseById(courseId);
        if (course == null) return "redirect:/courses";

        model.addAttribute("courseId", course.getId());
        model.addAttribute("courseTitle", course.getTitle());
        model.addAttribute("price", course.getPrice());

        return "payment"; // payment.jsp
    }

    // ================= PROCESS PAYMENT =================
    @PostMapping("/payment/process")
    public String processPayment(@RequestParam Long courseId,
                                 @RequestParam String method,
                                 HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        Course course = courseService.getCourseById(courseId);
        if (course == null) return "redirect:/courses";

        BigDecimal amount = BigDecimal.valueOf(course.getPrice());
        Payment payment;

        if ("COD".equalsIgnoreCase(method)) {
            payment = paymentService.saveCODPayment(user, courseId, amount);
        } else if ("ONLINE".equalsIgnoreCase(method)) {
            payment = paymentService.saveOnlinePayment("TXN-" + System.currentTimeMillis(), user, courseId, amount);
        } else {
            return "redirect:/payment?courseId=" + courseId;
        }

        if (payment == null) return "redirect:/courses"; // failed payment

        // Store payment in session for success page
        session.setAttribute("lastPayment", payment);

        return "redirect:/payment/success";
    }

    // ================= SUCCESS PAGE =================
    @GetMapping("/payment/success")
    public String paymentSuccess(HttpSession session, Model model) {
        Payment payment = (Payment) session.getAttribute("lastPayment");
        if (payment == null) return "redirect:/courses";

        // Format paymentTime
        String formattedTime = payment.getPaymentTime().format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm"));

        model.addAttribute("paymentId", payment.getPaymentId());
        model.addAttribute("amount", payment.getAmount());
        model.addAttribute("paymentDate", formattedTime);
        model.addAttribute("userName", payment.getUser().getName());
        model.addAttribute("courseTitle", payment.getCourse().getTitle());

        // Clear session
        session.removeAttribute("lastPayment");

        return "payment-success"; // payment-success.jsp
    }
}
