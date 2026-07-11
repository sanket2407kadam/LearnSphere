package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Notes;
import java.util.List;

public interface NotesService {

    void save(Notes notes);

    List<Notes> findByModuleId(Long moduleId);
}
