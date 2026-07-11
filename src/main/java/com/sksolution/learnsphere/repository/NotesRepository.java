package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.Notes;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface NotesRepository extends JpaRepository<Notes, Long> {

    List<Notes> findByModuleId(Long moduleId);
}
