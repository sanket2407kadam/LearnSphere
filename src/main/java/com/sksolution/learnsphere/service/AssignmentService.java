//package com.sksolution.learnsphere.service;
//
//import com.sksolution.learnsphere.entity.Assignment;
//import com.sksolution.learnsphere.entity.User;
//import com.sksolution.learnsphere.repository.AssignmentRepository;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Service;
//
//import java.util.List;
//
//@Service
//public class AssignmentService {
//
//    @Autowired
//    private AssignmentRepository assignmentRepository;
//
//    public void save(Assignment assignment) {
//        assignmentRepository.save(assignment);
//    }
//
//    public void delete(Long id) {
//        assignmentRepository.deleteById(id);
//    }
//
//    public List<Assignment> getAssignmentsByInstructor(User instructor) {
//        return assignmentRepository.findByInstructor(instructor);
//    }
//}
