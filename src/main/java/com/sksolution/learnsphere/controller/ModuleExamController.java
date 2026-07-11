//package com.sksolution.learnsphere.controller;
//
//import com.sksolution.learnsphere.entity.Module;
//import com.sksolution.learnsphere.entity.Quiz;
//import com.sksolution.learnsphere.entity.User;
//import com.sksolution.learnsphere.repository.ModuleRepository;
//import com.sksolution.learnsphere.repository.QuizRepository;
//import jakarta.servlet.http.HttpSession;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.*;
//
//import java.util.HashMap;
//import java.util.List;
//import java.util.Map;
//
//@Controller
//@RequestMapping("/module")
//public class ModuleExamController {
//
//    @Autowired
//    private ModuleRepository moduleRepo;
//
//    @Autowired
//    private QuizRepository quizRepo;
//
//    // GET request: show MCQ exam page
//    @GetMapping("/endExam")
//    public String showEndExam(@RequestParam Long courseId, HttpSession session, Model model) {
//        User user = (User) session.getAttribute("loggedUser");
//        if(user == null) return "redirect:/login";
//
//        // Get all modules
//        List<Module> modules = moduleRepo.findByCourseId(courseId);
//        model.addAttribute("modules", modules);
//
//        // Get quizzes for each module
//        Map<Long, List<Quiz>> moduleQuizzesMap = new HashMap<>();
//        for(Module m : modules){
//            List<Quiz> quizzes = quizRepo.findByModuleId(m.getId());
//            moduleQuizzesMap.put(m.getId(), quizzes);
//        }
//        model.addAttribute("moduleQuizzesMap", moduleQuizzesMap);
//        model.addAttribute("courseId", courseId);
//
//        return "moduleEndExam"; // JSP page
//    }
//
//    // POST request: submit MCQ answers
//    @PostMapping("/submitExam")
//    public String submitExam(@RequestParam Long courseId,
//                             @RequestParam Map<String,String> allParams,
//                             HttpSession session,
//                             Model model) {
//        User user = (User) session.getAttribute("loggedUser");
//        if(user == null) return "redirect:/login";
//
//        int totalQuestions = 0;
//        int correctAnswers = 0;
//
//        for(String key : allParams.keySet()){
//            if(key.startsWith("quiz_")){
//                totalQuestions++;
//                Long quizId = Long.parseLong(key.split("_")[1]);
//                Quiz quiz = quizRepo.findById(quizId).orElse(null);
//                if(quiz != null){
//                    String selected = allParams.get(key);
//                    if(selected.equalsIgnoreCase(quiz.getAnswer().trim())){
//                        correctAnswers++;
//                    }
//                }
//            }
//        }
//
//        int score = totalQuestions == 0 ? 0 : (int)(((double)correctAnswers / totalQuestions) * 100);
//
//        model.addAttribute("score", score);
//        model.addAttribute("user", user);
//        model.addAttribute("courseId", courseId);
//
//        return "moduleCertificate"; // JSP page
//    }
//}
