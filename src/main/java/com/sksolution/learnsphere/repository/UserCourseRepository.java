package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.entity.UserCourse;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.*;

import java.util.Optional;

public interface UserCourseRepository extends JpaRepository<UserCourse, Long> {

    boolean existsByUserAndCourse(User user, Course course);

    // NOTE: instructor is String in Course entity
    long countByCourse_Instructor(String instructorEmail);

    List<UserCourse> findByUser(User user);



    Optional<UserCourse> findByUser_IdAndCourse_Id(Long id, Long id1);
    // Count distinct courses for an instructor
    @Modifying
    @Query("DELETE FROM UserCourse uc WHERE uc.course.id = :courseId")
    void deleteByCourseId(@Param("courseId") Long courseId);

    // Count all student enrollments for an instructor
//    long countByCourseInstructorId(Long instructorId);
//
//    long countCoursesByInstructorId(Long instructorId);
//
//    long countStudentsByInstructorId(Long instructorId);
}

