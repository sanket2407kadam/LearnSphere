package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Module;
import com.sksolution.learnsphere.entity.User;

import java.util.List;

public interface ModuleService {
    List<Module> findModulesByInstructor(User instructor);
    Module findById(Long id);
    void save(Module module);
}
