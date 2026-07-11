package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.repository.CourseRepository;
import com.sksolution.learnsphere.repository.UserRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Controller
public class CourseController {

    @Autowired
    private CourseRepository courseRepository;

    @Autowired
    private UserRepository userRepository;

    @GetMapping("/courses")
    public String coursesPage(Model model, HttpSession session) {

        List<Course> courses = courseRepository.findAll();
        model.addAttribute("courses", courses);

        User sessionUser = (User) session.getAttribute("loggedUser");

        if (sessionUser != null) {

            // Load user again from DB so courses collection is initialized
            User user = userRepository.findById(sessionUser.getId()).orElse(null);

            if (user != null) {
                Set<Long> enrolledIds = user.getCourses()
                        .stream()
                        .map(Course::getId)
                        .collect(Collectors.toSet());

                model.addAttribute("enrolledIds", enrolledIds);
            }
        }

        return "courses";
    }
}
