package com.sksolution.learnsphere.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/aptitude-test")
public class AptitudeController {

    @GetMapping
    public String showTest() {
        // Questions are in JSP
        return "aptitude-test";
    }

    @PostMapping("/submit")
    public String submitTest(@RequestParam(required = false) List<Integer> answers, Model model) {

        // Correct answers for 50 questions (0-based index)
        int[] correctAnswers = {
                1,3,0,3,2,0,0,0,1,1,
                0,0,2,3,0,0,1,0,3,1,
                0,2,3,0,1,0,1,0,2,0,
                1,1,0,1,3,2,0,0,1,2,
                1,0,2,0,3,1,2,0,3,1
        };

        int score = 0;
        if (answers != null) {
            for (int i = 0; i < correctAnswers.length; i++) {
                if (i < answers.size() && answers.get(i) == correctAnswers[i]) {
                    score++;
                }
            }
        }

        model.addAttribute("score", score);
        model.addAttribute("total", correctAnswers.length);
        return "aptitude-result";
    }
}
