package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Notes;
import com.sksolution.learnsphere.repository.NotesRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class NotesServiceImpl implements NotesService {

    @Autowired
    private NotesRepository notesRepository;

    @Override
    public void save(Notes notes) {
        notesRepository.save(notes);
    }

    @Override
    public List<Notes> findByModuleId(Long moduleId) {
        return notesRepository.findByModuleId(moduleId);
    }
}
