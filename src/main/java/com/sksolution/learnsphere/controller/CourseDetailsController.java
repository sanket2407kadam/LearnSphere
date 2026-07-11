package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.repository.CourseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class CourseDetailsController {

    @Autowired
    private CourseRepository courseRepository;

    @GetMapping("/course-details")
    public String courseDetails(@RequestParam("id") Long courseId, Model model) {
        Course course = courseRepository.findById(courseId).orElse(null);

        if (course == null) {
            return "redirect:/courses"; // if course not found, redirect back
        }

        model.addAttribute("course", course);
        return "course-details"; // course-details.jsp
    }
}
