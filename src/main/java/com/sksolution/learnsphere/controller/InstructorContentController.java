package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.*;
import com.sksolution.learnsphere.entity.Module;
import com.sksolution.learnsphere.repository.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/instructor")
public class InstructorContentController {

    @Autowired
    private CourseRepository courseRepo;

    @Autowired
    private ModuleRepository moduleRepo;

    @Autowired
    private VideoRepository videoRepo;

    @Autowired
    private AssignmentRepository assignmentRepo;

    @Autowired
    private QuizRepository quizRepo;

    @Autowired
    private NotesRepository notesRepo;

    // ===================== DASHBOARD =====================
    @GetMapping("/content")
    public String instructorContent(Model model, HttpSession session) {

        User instructor = (User) session.getAttribute("loggedUser");

        // 1. Get instructor courses
        List<Course> courses = courseRepo.findByInstructor(instructor.getName());

        // 2. Get modules from courses
        List<Module> modules = new ArrayList<>();
        for (Course c : courses) {
            modules.addAll(moduleRepo.findByCourse(c));
        }

        model.addAttribute("courses", courses);
        model.addAttribute("modules", modules);
        model.addAttribute("instructorName", instructor.getName());

        return "instructor-content";
    }

    // ===================== COURSE =====================
    @PostMapping("/course/save")
    public String saveCourse(
            @RequestParam String title,
            @RequestParam String category,
            @RequestParam String description,
            @RequestParam double price,
            @RequestParam String duration,
            @RequestParam String imageUrl,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        User instructor = (User) session.getAttribute("loggedUser");

        Course course = new Course();
        course.setTitle(title);
        course.setCategory(category);
        course.setDescription(description);
        course.setPrice(price);
        course.setDuration(duration); // Added duration
        course.setInstructor(instructor.getName());
        course.setImageUrl(imageUrl);

        courseRepo.save(course);

        redirectAttributes.addFlashAttribute("msg", "✅ Course added successfully!");
        return "redirect:/instructor/content";
    }

    // ===================== MODULE =====================
    @PostMapping("/module/save")
    public String saveModule(
            @RequestParam Long courseId,
            @RequestParam String title,
            @RequestParam String description,
            RedirectAttributes redirectAttributes
    ) {
        Course course = courseRepo.findById(courseId).orElse(null);

        Module module = new Module();
        module.setTitle(title);
        module.setDescription(description);
        module.setCourse(course);

        moduleRepo.save(module);

        redirectAttributes.addFlashAttribute("msg", "✅ Module added successfully!");
        return "redirect:/instructor/content";
    }

    // ===================== VIDEO =====================
    @PostMapping("/video/add")
    public String addVideo(
            @RequestParam Long moduleId,
            @RequestParam String title,
            @RequestParam String videoUrl,
            RedirectAttributes redirectAttributes
    ) {
        Module module = moduleRepo.findById(moduleId).orElse(null);

        Video video = new Video();
        video.setTitle(title);
        video.setVideoUrl(videoUrl);
        video.setModule(module);

        videoRepo.save(video);

        redirectAttributes.addFlashAttribute("msg", "✅ Video added successfully!");
        return "redirect:/instructor/content";
    }

    // ===================== ASSIGNMENT =====================
    @PostMapping("/assignment/add")
    public String addAssignment(
            @RequestParam Long moduleId,
            @RequestParam String title,
            @RequestParam String description,
            RedirectAttributes redirectAttributes
    ) {
        Module module = moduleRepo.findById(moduleId).orElse(null);

        Assignment assignment = new Assignment();
        assignment.setTitle(title);
        assignment.setDescription(description);
        assignment.setModule(module);

        assignmentRepo.save(assignment);

        redirectAttributes.addFlashAttribute("msg", "✅ Assignment added successfully!");
        return "redirect:/instructor/content";
    }

    // ===================== QUIZ =====================
    @PostMapping("/quiz/add")
    public String addQuiz(
            @RequestParam Long moduleId,
            @RequestParam String question,
            @RequestParam String answer,
            RedirectAttributes redirectAttributes
    ) {
        Module module = moduleRepo.findById(moduleId).orElse(null);

        Quiz quiz = new Quiz();
        quiz.setQuestion(question);
        quiz.setAnswer(answer);
        quiz.setModule(module);

        quizRepo.save(quiz);

        redirectAttributes.addFlashAttribute("msg", "✅ Quiz added successfully!");
        return "redirect:/instructor/content";
    }

    // ===================== NOTES =====================
    @PostMapping("/notes/add")
    public String addNotes(
            @RequestParam Long moduleId,
            @RequestParam String title,
            @RequestParam String content,
            RedirectAttributes redirectAttributes
    ) {
        Module module = moduleRepo.findById(moduleId).orElse(null);

        Notes notes = new Notes();
        notes.setTitle(title);
        notes.setContent(content);
        notes.setModule(module);

        notesRepo.save(notes);

        redirectAttributes.addFlashAttribute("msg", "✅ Notes added successfully!");
        return "redirect:/instructor/content";
    }
}
