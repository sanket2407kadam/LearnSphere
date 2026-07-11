package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.Course;
import jakarta.transaction.Transactional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CourseRepository extends JpaRepository<Course, Long> {

    // Count courses by instructor email (or username, whatever is stored in Course.instructor)
    long countByInstructor(String instructor);

    List<Course> findByInstructor(String instructorIdentifier);

    Course findByTitle(String title);
    List<Course> findByActiveTrue();

    @Transactional
    @Modifying
    @Query("DELETE FROM UserCourse uc WHERE uc.course.id = :courseId")
    void deleteByCourseId(@Param("courseId") Long courseId);

}
