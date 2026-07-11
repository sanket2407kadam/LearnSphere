package com.sksolution.learnsphere.admin.service;

import org.springframework.stereotype.Service;

@Service
public class AdminService {

    private static final String ADMIN_USERNAME = "admin";
    private static final String ADMIN_PASSWORD = "admin123";

    // ADMIN LOGIN VALIDATION
    public boolean validateAdmin(String username, String password) {
        return ADMIN_USERNAME.equals(username) && ADMIN_PASSWORD.equals(password);
    }

    // CHECK ADMIN SESSION
    public boolean isAdminLoggedIn(Object adminSession) {
        return adminSession != null;
    }
}
