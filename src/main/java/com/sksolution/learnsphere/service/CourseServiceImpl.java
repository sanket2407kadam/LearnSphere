package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.repository.CourseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class CourseServiceImpl extends CourseService {

    @Autowired
    private CourseRepository courseRepository;

    @Override
    public Course findById(Long id) {
        return courseRepository.findById(id).orElse(null);
    }
}
