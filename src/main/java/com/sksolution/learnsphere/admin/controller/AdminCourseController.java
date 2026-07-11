package com.sksolution.learnsphere.admin.controller;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.repository.CourseRepository;
import com.sksolution.learnsphere.repository.UserCourseRepository;
import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminCourseController {

    @Autowired
    private CourseRepository courseRepository;

    @Autowired
    private UserCourseRepository userCourseRepository;

    // 🔹 View all courses
    @GetMapping("/courses")
    public String viewCourses(Model model) {
        model.addAttribute("courses", courseRepository.findAll());
        return "admin-courses";
    }

    // 🔹 Open add course page
    @GetMapping("/add-course")
    public String addCoursePage(Model model) {
        model.addAttribute("course", new Course());
        return "add-course";
    }

    // 🔹 Save course
    @PostMapping("/save-course")
    public String saveCourse(@ModelAttribute Course course) {
        courseRepository.save(course);
        return "redirect:/admin/courses";
    }

    // 🔹 Delete course (FIXED FK ISSUE)
    @Transactional
    @GetMapping("/delete-course/{id}")
    public String deleteCourse(@PathVariable Long id) {

        // 1️⃣ First delete enrollments
        userCourseRepository.deleteByCourseId(id);

        // 2️⃣ Then delete course
        courseRepository.deleteById(id);

        return "redirect:/admin/courses";
    }
}
