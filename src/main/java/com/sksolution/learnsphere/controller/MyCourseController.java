package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.entity.UserCourse;
import com.sksolution.learnsphere.repository.UserCourseRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;
import java.util.stream.Collectors;

@Controller
public class MyCourseController {

    @Autowired
    private UserCourseRepository userCourseRepository;

    @GetMapping("/my-courses")
    public String myCourses(HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) {
            return "redirect:/login";
        }

        //  Fetch enrollments
        List<UserCourse> enrollments =
                userCourseRepository.findByUser(user);

        //  Extract courses
        List<?> courses = enrollments.stream()
                .map(UserCourse::getCourse)
                .collect(Collectors.toList());

        model.addAttribute("courses", courses);

        return "my-courses";
    }
}
