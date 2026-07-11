package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.Assignment;
import com.sksolution.learnsphere.entity.User;
import org.jspecify.annotations.Nullable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface AssignmentRepository extends JpaRepository<Assignment, Long> {

    List<Assignment> findByModule(Module module);

    List<Assignment> findByModuleId(Long moduleId);



}
