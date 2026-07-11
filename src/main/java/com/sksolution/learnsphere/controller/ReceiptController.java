package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.Payment;
import com.sksolution.learnsphere.repository.PaymentRepository;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.io.IOException;
import java.time.format.DateTimeFormatter;

@Controller
public class ReceiptController {

    @Autowired
    private PaymentRepository paymentRepository;

    @GetMapping("/download-receipt")
    public void downloadReceipt(@RequestParam String paymentId, HttpServletResponse response) throws IOException {
        Payment payment = paymentRepository.findByPaymentId(paymentId);
        if (payment == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Payment not found");
            return;
        }

        // Set headers to trigger download
        response.setContentType("text/html");
        response.setHeader("Content-Disposition", "attachment; filename=receipt-" + paymentId + ".html");

        // Format paymentTime
        String formattedDate = payment.getPaymentTime().format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm"));

        // Generate simple HTML receipt
        StringBuilder html = new StringBuilder();
        html.append("<!DOCTYPE html><html><head><meta charset='UTF-8'><title>Receipt</title>");
        html.append("<style>");
        html.append("body { font-family: Arial, sans-serif; padding: 20px; }");
        html.append(".receipt { max-width: 600px; margin: auto; border: 2px solid #3b82f6; border-radius: 10px; padding: 20px; }");
        html.append(".receipt h2 { color: #10b981; }");
        html.append(".receipt p { font-size: 1.1rem; margin: 8px 0; }");
        html.append("</style></head><body>");
        html.append("<div class='receipt'>");
        html.append("<h2>Payment Receipt</h2>");
        html.append("<p><strong>Payment ID:</strong> ").append(payment.getPaymentId()).append("</p>");
        html.append("<p><strong>Course Name:</strong> ").append(payment.getCourse().getTitle()).append("</p>");
        html.append("<p><strong>Payer Name:</strong> ").append(payment.getUser().getName()).append("</p>");
        html.append("<p><strong>Amount Paid:</strong> ₹").append(payment.getAmount()).append("</p>");
        html.append("<p><strong>Payment Date:</strong> ").append(formattedDate).append("</p>");
        html.append("<p><strong>Payment Method:</strong> ").append(payment.getMethod()).append("</p>");
        html.append("</div></body></html>");

        // Write HTML to response
        response.getWriter().write(html.toString());
    }
}
