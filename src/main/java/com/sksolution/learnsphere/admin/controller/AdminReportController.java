package com.sksolution.learnsphere.admin.controller;

import com.sksolution.learnsphere.repository.CourseRepository;
import com.sksolution.learnsphere.repository.UserRepository;
import com.sksolution.learnsphere.repository.UserCourseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/admin")
public class AdminReportController {

    @Autowired
    private CourseRepository courseRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private UserCourseRepository userCourseRepository;

    @GetMapping("/reports")
    public String reports(Model model) {

        long totalCourses = courseRepository.count();
        long totalUsers = userRepository.count();
        long totalEnrollments = userCourseRepository.count();

        // Revenue logic (basic)
        double totalRevenue = userCourseRepository
                .findAll()
                .stream()
                .mapToDouble(uc -> uc.getCourse().getPrice())
                .sum();

        model.addAttribute("totalCourses", totalCourses);
        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("totalEnrollments", totalEnrollments);
        model.addAttribute("totalRevenue", totalRevenue);

        return "admin-reports";
    }
}
