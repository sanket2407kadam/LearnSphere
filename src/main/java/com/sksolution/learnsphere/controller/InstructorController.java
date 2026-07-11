
        package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.repository.UserCourseRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class InstructorController {

    @Autowired
    private UserCourseRepository userCourseRepository;

    @GetMapping("/instructor/dashboard")
    public String dashboard(HttpSession session, Model model) {

        User instructor = (User) session.getAttribute("loggedUser");
        if (instructor == null) {
            return "redirect:/login";
        }

        long totalStudents = userCourseRepository.countByCourse_Instructor(instructor.getEmail());

        model.addAttribute("totalStudents", totalStudents);
        model.addAttribute("instructorName", instructor.getName());

        return "instructor-dashboard";
    }
}