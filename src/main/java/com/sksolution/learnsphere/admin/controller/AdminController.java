//package com.sksolution.learnsphere.admin.controller;
//
//import com.sksolution.learnsphere.entity.Course;
//import com.sksolution.learnsphere.entity.User;
//import com.sksolution.learnsphere.repository.CourseRepository;
//import com.sksolution.learnsphere.repository.UserRepository;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.*;
//
//@Controller
//@RequestMapping("/admin")
//public class AdminController {
//
//    @Autowired
//    private CourseRepository courseRepository;
//
//    @Autowired
//    private UserRepository userRepository;
//
//    // ---------------- DASHBOARD ----------------
//
//    // ---------------- COURSES ----------------
//    @GetMapping("/courses")
//    public String courses(Model model) {
//        model.addAttribute("courses", courseRepository.findAll());
//        return "admin-courses";
//    }
//
//    @PostMapping("/add-courses")
//    public String addCourse(Course course) {
//        courseRepository.save(course);
//        return "redirect:/admin/add/courses";
//    }
//
//    @GetMapping("/delete-course/{id}")
//    public String deleteCourse(@PathVariable Long id) {
//        courseRepository.deleteById(id);
//        return "redirect:/admin/courses";
//    }
//
//    // ---------------- USERS ----------------
//    @GetMapping("/users")
//    public String users(Model model) {
//        model.addAttribute("users", userRepository.findAll());
//        return "admin-users";
//    }
//    // ---------------- REPORTS ----------------
//
//
//}
