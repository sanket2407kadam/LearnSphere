package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    private BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    // ================= Check if email exists =================
    public boolean existsByEmail(String email) {
        return userRepository.findByEmail(email.trim()) != null;
    }

    // ================= Register user =================
    public void register(User user) {
        // Encode password before saving
        user.setPassword(passwordEncoder.encode(user.getPassword().trim()));
        userRepository.save(user);
    }

    // ================= Login user =================
    public User login(String email, String password) {
        User user = userRepository.findByEmail(email.trim());
        if (user != null && passwordEncoder.matches(password.trim(), user.getPassword())) {
            return user;
        }
        return null;
    }

    // ================= Find user by email =================
    public User findByEmail(String email) {
        return userRepository.findByEmail(email.trim());
    }

    // ================= Update user (for password reset etc.) =================
    public void update(User user) {
        // Encode new password before saving
        user.setPassword(passwordEncoder.encode(user.getPassword().trim()));
        userRepository.save(user);
    }
}
