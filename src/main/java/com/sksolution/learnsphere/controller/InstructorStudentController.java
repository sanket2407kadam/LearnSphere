//package com.sksolution.learnsphere.controller;
//
//import com.sksolution.learnsphere.entity.Course;
//import com.sksolution.learnsphere.entity.User;
//import com.sksolution.learnsphere.entity.Student;
//import jakarta.servlet.http.HttpSession;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.*;
//
//import java.util.*;
//
//@Controller
//@RequestMapping("/instructor")
//public class InstructorStudentController {
//
//    // View students of a specific course
//    @GetMapping("/course/{courseId}/students")
//    public String viewStudents(
//            @PathVariable Long courseId,
//            HttpSession session,
//            Model model) {
//
//        // Get the logged-in instructor from session
//        User instructor = (User) session.getAttribute("loggedUser");
//        if (instructor == null) {
//            return "redirect:/login";
//        }
//
//        // ====== Dummy data for demonstration ======
//        // In real app, fetch from database using repository
//        List<Course> courses = new ArrayList<>();
//
//        // Course 1 with students
//        Course course1 = new Course();
//        course1.setId(1L);
//        course1.setTitle("Java Programming");
//        course1.setInstructorId(instructor.getId());
//        course1.setStudents(Arrays.asList(
//                new Student(1L, "Alice Johnson", "alice@example.com"),
//                new Student(2L, "Bob Smith", "bob@example.com")
//        ));
//
//        // Course 2 with students
//        Course course2 = new Course();
//        course2.setId(2L);
//        course2.setTitle("Python Programming");
//        course2.setInstructorId(instructor.getId());
//        course2.setStudents(Arrays.asList(
//                new Student(3L, "Charlie Brown", "charlie@example.com")
//        ));
//
//        courses.add(course1);
//        courses.add(course2);
//
//        // Find the requested course by ID
//        Course selectedCourse = courses.stream()
//                .filter(c -> c.getId().equals(courseId))
//                .findFirst()
//                .orElse(null);
//
//        if (selectedCourse == null) {
//            return "redirect:/instructor/dashboard";
//        }
//
//        // Security check: ensure instructor owns this course
//        if (!selectedCourse.getInstructorId().equals(instructor.getId())) {
//            return "redirect:/instructor/dashboard";
//        }
//
//        model.addAttribute("course", selectedCourse);
//        model.addAttribute("students", selectedCourse.getStudents());
//        model.addAttribute("instructorName", instructor.getName());
//
//        return "enrolled-students"; // JSP page to display students
//    }
//}
