//package com.sksolution.learnsphere.service;
//
//import com.sksolution.learnsphere.entity.Module;
//import com.sksolution.learnsphere.entity.User;
//import com.sksolution.learnsphere.repository.ModuleRepository;
//import com.sksolution.learnsphere.service.ModuleService;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Service;
//
//import java.util.List;
//
//@Service
//public class ModuleServiceImpl implements ModuleService {
//
//    @Autowired
//    private ModuleRepository moduleRepository;
//
//    @Override
//    public List<Module> findModulesByInstructor(User instructor) {
//        return moduleRepository.findByInstructor(instructor);
//    }
//
//    @Override
//    public Module findById(Long id) {
//        return moduleRepository.findById(id).orElse(null);
//    }
//
//    @Override
//    public void save(Module module) {
//        moduleRepository.save(module);
//    }
//}
