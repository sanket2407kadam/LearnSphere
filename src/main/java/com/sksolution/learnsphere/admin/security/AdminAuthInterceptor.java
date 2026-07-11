package com.sksolution.learnsphere.admin.security;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.web.servlet.HandlerInterceptor;

public class AdminAuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        Object admin = request.getSession().getAttribute("admin");

        if (admin == null) {
            response.sendRedirect("/admin/login");
            return false;
        }
        return true;
    }
}
