package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.entity.Role;
import com.sksolution.learnsphere.repository.UserRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class EditProfileController {

    @Autowired
    private UserRepository userRepository;

    // ================= SHOW EDIT PROFILE PAGE =================
    @GetMapping("/profile/edit")
    public String editProfile(HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) {
            return "redirect:/login";
        }

        model.addAttribute("user", user);
        return "edit-profile";
    }

    // ================= UPDATE PROFILE (NAME + ROLE) =================
    @PostMapping("/profile/update")
    public String updateProfile(@RequestParam("name") String name,
                                @RequestParam("role") String role,
                                HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) {
            return "redirect:/login";
        }

        // update name
        user.setName(name);

        // convert String to Enum safely
        try {
            Role selectedRole = Role.valueOf(role);
            user.setRole(selectedRole);
        } catch (IllegalArgumentException e) {
            // invalid role value → ignore change
        }

        userRepository.save(user);
        session.setAttribute("loggedUser", user);

        return "redirect:/profile";
    }
}
