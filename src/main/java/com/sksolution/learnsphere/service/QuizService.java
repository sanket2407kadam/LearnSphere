package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Quiz;
import com.sksolution.learnsphere.repository.QuizRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class QuizService {

    @Autowired
    private QuizRepository quizRepository;

    // ✅ Save quiz question
    public void save(Quiz quiz) {
        quizRepository.save(quiz);
    }

    // ✅ Get all quizzes for a module
    public List<Quiz> getByModuleId(Long moduleId) {
        return quizRepository.findByModuleId(moduleId);
    }

    // ✅ Get quiz by id
    public Quiz getById(Long id) {
        return quizRepository.findById(id).orElse(null);
    }

    // ✅ Delete quiz
    public void delete(Long id) {
        quizRepository.deleteById(id);
    }
}
