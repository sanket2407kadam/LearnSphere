package com.sksolution.learnsphere.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class InstructorPaymentController {

    @GetMapping("/instructor/payment")
    public String instructorPaymentPage(HttpSession session, Model model) {
        // Get real instructor name from session
        String instructorName = (String) session.getAttribute("loggedInstructorName");
        if (instructorName == null) {
            instructorName = "Instructor"; // fallback
        }

        // Hardcoded payment data
        model.addAttribute("instructorName", instructorName);
        model.addAttribute("totalEarnings", 1200);
        model.addAttribute("pendingPayments", 300);
        model.addAttribute("receivedPayments", 900);

        return "instructor-payment";
    }
}
