package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.entity.UserCourse;
import com.sksolution.learnsphere.repository.UserCourseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class UserCourseService {

    @Autowired
    private UserCourseRepository userCourseRepository;

    public UserCourse enrollUser(User user, Course course) {

        Optional<UserCourse> existing =
                userCourseRepository.findByUser_IdAndCourse_Id(
                        user.getId(), course.getId());

        if (existing.isPresent()) {
            return existing.get();
        }

        UserCourse uc = new UserCourse();
        uc.setUser(user);
        uc.setCourse(course);
        uc.setProgress(0);

        return userCourseRepository.save(uc);
    }

    public void updateProgress(User user, Course course, int progress) {

        UserCourse uc =
                userCourseRepository
                        .findByUser_IdAndCourse_Id(user.getId(), course.getId())
                        .orElseThrow(() -> new RuntimeException("Enrollment not found"));

        uc.setProgress(progress);
        userCourseRepository.save(uc);
    }
}
