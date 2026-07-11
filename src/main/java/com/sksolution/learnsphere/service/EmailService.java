package com.sksolution.learnsphere.service;

import jakarta.validation.constraints.NotNull;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import java.math.BigDecimal;

@Service
public class EmailService {

    @Autowired
    private JavaMailSender mailSender;

    public void sendPaymentSuccessMail(String toEmail, String courseTitle, @NotNull BigDecimal amount) {

        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            helper.setFrom("your_email@gmail.com");
            helper.setTo(toEmail);
            helper.setSubject("Payment Successful - LearnSphere");

            String body = "<h2>Payment Successful 🎉</h2>"
                    + "<p>Dear Student,</p>"
                    + "<p>Your payment for the course <b>" + courseTitle + "</b> was successful.</p>"
                    + "<p><b>Amount Paid:</b> ₹" + amount + "</p>"
                    + "<p>Thank you for purchasing from LearnSphere.</p>"
                    + "<br>"
                    + "<p>Happy Learning! 😊</p>";

            helper.setText(body, true);

            mailSender.send(message);

        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }
}
