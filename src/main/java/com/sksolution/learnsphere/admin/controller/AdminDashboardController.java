package com.sksolution.learnsphere.admin.controller;

import com.sksolution.learnsphere.entity.UserCourse;
import com.sksolution.learnsphere.repository.CourseRepository;
import com.sksolution.learnsphere.repository.UserRepository;
import com.sksolution.learnsphere.repository.UserCourseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class AdminDashboardController {

    @Autowired
    private CourseRepository courseRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private UserCourseRepository userCourseRepository;

    @GetMapping("/admin/dashboard")
    public String dashboard(Model model) {

        model.addAttribute("totalCourses", courseRepository.count());
        model.addAttribute("totalUsers", userRepository.count());
        model.addAttribute("totalEnrollments", userCourseRepository.count());

        // 🔹 Calculate total revenue using a for-loop
        List<UserCourse> enrollments = userCourseRepository.findAll();
        double totalRevenue = 0;

        for (UserCourse uc : enrollments) {
            if (uc.getCourse() != null) {  // only check if course exists
                totalRevenue += uc.getCourse().getPrice(); // primitive double, no null check needed
            }
        }

        model.addAttribute("totalRevenue", totalRevenue);

        return "admin-dashboard";
    }
}
