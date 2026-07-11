package com.sksolution.learnsphere.admin.controller;

import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.repository.UserRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminUserController {

    @Autowired
    private UserRepository userRepository;

    // ================= USERS PAGE =================
    @GetMapping("/users")
    public String usersPage(HttpSession session, Model model) {
        Object admin = session.getAttribute("admin");
        if (admin == null) {
            return "redirect:/admin-login";
        }

        List<User> users = userRepository.findAll();
        model.addAttribute("users", users);
        return "admin-users"; // admin-users.jsp
    }

    // ================= DELETE USER =================
    @GetMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable Long id, HttpSession session, RedirectAttributes redirectAttributes) {
        Object admin = session.getAttribute("admin");
        if (admin == null) {
            return "redirect:/admin-login";
        }

        if (userRepository.existsById(id)) {
            userRepository.deleteById(id);
            redirectAttributes.addFlashAttribute("success", "User deleted successfully!");
        } else {
            redirectAttributes.addFlashAttribute("error", "User not found.");
        }

        return "redirect:/admin/users";
    }

    // ================= VIEW SINGLE USER =================
    @GetMapping("/users/view/{id}")
    public String viewUser(@PathVariable Long id, HttpSession session, Model model, RedirectAttributes redirectAttributes) {
        Object admin = session.getAttribute("admin");
        if (admin == null) {
            return "redirect:/admin-login";
        }

        User user = userRepository.findById(id).orElse(null);
        if (user == null) {
            redirectAttributes.addFlashAttribute("error", "User not found.");
            return "redirect:/admin/users";
        }

        model.addAttribute("user", user);
        return "admin-view-user"; // admin-view-user.jsp
    }
}
