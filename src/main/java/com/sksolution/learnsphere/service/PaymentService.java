package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.entity.Payment;
import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.entity.UserCourse;
import com.sksolution.learnsphere.repository.CourseRepository;
import com.sksolution.learnsphere.repository.PaymentRepository;
import com.sksolution.learnsphere.repository.UserCourseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Service
public class PaymentService {

    @Autowired
    private PaymentRepository paymentRepository;

    @Autowired
    private CourseRepository courseRepository;

    @Autowired
    private UserCourseRepository userCourseRepository;

    // ================= COD PAYMENT =================
    public Payment saveCODPayment(User user, Long courseId, BigDecimal amount) {

        Course course = courseRepository.findById(courseId).orElse(null);
        if (course == null) return null;

        // Prevent duplicate enrollment
        if (userCourseRepository.existsByUserAndCourse(user, course)) return null;

        // Create Payment
        Payment payment = new Payment();
        payment.setPaymentId("COD-" + UUID.randomUUID());
        payment.setUser(user);
        payment.setCourse(course);
        payment.setAmount(amount);
        payment.setMethod("COD");
        payment.setStatus("SUCCESS");
        payment.setPaymentTime(LocalDateTime.now());

        Payment savedPayment = paymentRepository.save(payment);

        // Enroll user
        enrollUser(user, course);

        return savedPayment;
    }

    // ================= ONLINE PAYMENT =================
    public Payment saveOnlinePayment(String paymentId, User user, Long courseId, BigDecimal amount) {

        Course course = courseRepository.findById(courseId).orElse(null);
        if (course == null) return null;

        if (userCourseRepository.existsByUserAndCourse(user, course)) return null;

        Payment payment = new Payment();
        payment.setPaymentId(paymentId);
        payment.setUser(user);
        payment.setCourse(course);
        payment.setAmount(amount);
        payment.setMethod("ONLINE");
        payment.setStatus("SUCCESS");
        payment.setPaymentTime(LocalDateTime.now());

        Payment savedPayment = paymentRepository.save(payment);

        enrollUser(user, course);

        return savedPayment;
    }

    // ================= ENROLL USER =================
    private void enrollUser(User user, Course course) {
        UserCourse uc = new UserCourse();
        uc.setUser(user);
        uc.setCourse(course);
        uc.setProgress(0);
        userCourseRepository.save(uc);
    }
}
