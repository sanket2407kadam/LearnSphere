package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.repository.CourseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CourseService {

    @Autowired
    private CourseRepository courseRepository;

    public List<Course> getAllCourses() {
        return courseRepository.findAll();
    }

    public Course getCourseById(Long id) {
        return courseRepository.findById(id).orElse(null);
    }

    public Course getById(Long id) {
        return courseRepository.findById(id).orElse(null);
    }

    public Course save(Course course) {
        return courseRepository.save(course);
    }

    public void delete(Long id) {
        courseRepository.deleteById(id);
    }
    public List<Course> getCoursesByInstructor(String email) {
        return courseRepository.findByInstructor(email);
    }



    public List<Course> findByInstructor(String name) {
        return courseRepository.findByInstructor(name);
    }

    public Course findById(Long id) {
        return courseRepository.findById(id).orElse(null);
    }
}
