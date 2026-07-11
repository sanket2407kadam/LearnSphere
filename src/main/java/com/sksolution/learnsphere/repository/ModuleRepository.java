package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.Course;
import com.sksolution.learnsphere.entity.Module;
import com.sksolution.learnsphere.entity.User;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ModuleRepository extends JpaRepository<Module, Long> {



    List<Module> findByCourse(Course course);
    @EntityGraph(attributePaths = {
            "videos",
            "assignments",
            "notes",
            "quizzes"
    })
    Module findWithAllContentById(Long id);

    List<Module> findByCourseId(Long courseId);


}
