package com.sksolution.learnsphere.admin.controller;

import com.sksolution.learnsphere.entity.Role;
import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminInstructorController {

    @Autowired
    private UserRepository userRepository;

    // View all instructors
    @GetMapping("/instructors")
    public String viewInstructors(Model model) {
        List<User> instructors = userRepository.findByRole(Role.INSTRUCTOR);
        model.addAttribute("instructors", instructors);
        return "admin-instructors"; // JSP name without extension
    }

    // Delete instructor
    @GetMapping("/delete-instructor/{id}")
    public String deleteInstructor(@PathVariable Long id) {
        userRepository.deleteById(id);
        return "redirect:/admin/instructors";
    }
    // Open add instructor page
    @GetMapping("/add-instructor")
    public String addInstructorPage(Model model) {
        model.addAttribute("instructor", new User());
        return "admin-add-instructor"; // JSP page
    }

    // Save new instructor
    @PostMapping("/save-instructor")
    public String saveInstructor(@ModelAttribute User instructor) {
        instructor.setRole(Role.INSTRUCTOR); // Assign instructor role
        userRepository.save(instructor);
        return "redirect:/admin/instructors";
    }

}
