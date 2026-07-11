package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.RestTemplate;

import java.util.List;
import java.util.Map;

@Controller
public class ExternalQuizController {

    private static final String QUESTIONS_API = "https://opentdb.com/api.php?amount=10&type=multiple";

    // GET — show MCQs from internet
    @GetMapping("/module/externalExam")
    public String showExternalExam(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        RestTemplate restTemplate = new RestTemplate();
        try {
            Map<String, Object> response = restTemplate.getForObject(QUESTIONS_API, Map.class);
            if (response != null && response.containsKey("results")) {
                List<Map<String, Object>> questions = (List<Map<String, Object>>) response.get("results");
                model.addAttribute("questions", questions);
            } else {
                model.addAttribute("questions", List.of()); // empty list if API fails
                model.addAttribute("error", "No questions found from the API.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("questions", List.of()); // empty list if network/API error
            model.addAttribute("error", "Failed to fetch quiz questions. Please try again later.");
        }

        return "externalExam";
    }

    // POST — calculate answers
    @PostMapping("/module/submitExternalExam")
    public String submitExternalExam(
            @RequestParam Map<String, String> allParams,
            HttpSession session,
            Model model) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        int total = 0, correct = 0;

        for (String key : allParams.keySet()) {
            if (key.startsWith("q_") && !key.endsWith("_correct")) {
                total++;
                String selected = allParams.get(key);
                String correctAnswer = allParams.getOrDefault(key + "_correct", "");
                if (selected != null && selected.equals(correctAnswer)) {
                    correct++;
                }
            }
        }

        int score = (total == 0 ? 0 : (correct * 100) / total);
        model.addAttribute("score", score);
        model.addAttribute("user", user);
        model.addAttribute("totalQuestions", total);
        model.addAttribute("correctAnswers", correct);

        return "moduleCertificate";
    }
}
