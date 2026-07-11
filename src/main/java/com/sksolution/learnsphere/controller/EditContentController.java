package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.*;
import com.sksolution.learnsphere.entity.Module;
import com.sksolution.learnsphere.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/instructor/edit")
public class EditContentController {

    @Autowired private CourseRepository courseRepo;
    @Autowired private ModuleRepository moduleRepo;
    @Autowired private VideoRepository videoRepo;
    @Autowired private AssignmentRepository assignmentRepo;
    @Autowired private QuizRepository quizRepo;
    @Autowired private NotesRepository notesRepo;

    // ================= EDIT PAGE =================
    @GetMapping
    public String editContent(
            @RequestParam(required = false) Long courseId,
            @RequestParam(required = false) Long moduleId,
            @RequestParam(required = false) Long videoId,
            @RequestParam(required = false) Long assignmentId,
            @RequestParam(required = false) Long quizId,
            @RequestParam(required = false) Long notesId,
            @RequestParam(required = false) String msg,
            Model model) {

        model.addAttribute("courses", courseRepo.findAll());
        model.addAttribute("modules", moduleRepo.findAll());

        if (courseId != null)
            model.addAttribute("editCourse", courseRepo.findById(courseId).orElse(null));

        if (moduleId != null)
            model.addAttribute("editModule", moduleRepo.findById(moduleId).orElse(null));

        if (videoId != null)
            model.addAttribute("editVideo", videoRepo.findById(videoId).orElse(null));

        if (assignmentId != null)
            model.addAttribute("editAssignment", assignmentRepo.findById(assignmentId).orElse(null));

        if (quizId != null)
            model.addAttribute("editQuiz", quizRepo.findById(quizId).orElse(null));

        if (notesId != null)
            model.addAttribute("editNotes", notesRepo.findById(notesId).orElse(null));

        model.addAttribute("msg", msg);

        return "edit-content";
    }

    // ================= UPDATE COURSE =================
    @PostMapping("/course")
    public String updateCourse(Course course, RedirectAttributes ra) {
        courseRepo.save(course);
        ra.addAttribute("courseId", course.getId());
        ra.addAttribute("msg", "Course updated successfully!");
        return "redirect:/instructor/edit";
    }

    // ================= UPDATE MODULE =================
    @PostMapping("/module")
    public String updateModule(@RequestParam Long id,
                               @RequestParam Long courseId,
                               @RequestParam String title,
                               @RequestParam String description,
                               RedirectAttributes ra) {

        Module module = moduleRepo.findById(id).orElse(null);
        Course course = courseRepo.findById(courseId).orElse(null);

        if (module != null && course != null) {
            module.setTitle(title);
//            module.setDescription(description);
            module.setCourse(course);
            moduleRepo.save(module);
        }

        ra.addAttribute("moduleId", id);
        ra.addAttribute("msg", "Module updated successfully!");
        return "redirect:/instructor/edit";
    }

    // ================= UPDATE VIDEO =================
    @PostMapping("/video")
    public String updateVideo(@RequestParam Long id,
                              @RequestParam Long moduleId,
                              @RequestParam String title,
                              @RequestParam String videoUrl,
                              RedirectAttributes ra) {

        Video video = videoRepo.findById(id).orElse(null);
        Module module = moduleRepo.findById(moduleId).orElse(null);

        if (video != null && module != null) {
            video.setTitle(title);
            video.setVideoUrl(videoUrl);
            video.setModule(module);
            videoRepo.save(video);
        }

        ra.addAttribute("videoId", id);
        ra.addAttribute("msg", "Video updated successfully!");
        return "redirect:/instructor/edit";
    }

    // ================= UPDATE ASSIGNMENT =================
    @PostMapping("/assignment")
    public String updateAssignment(@RequestParam Long id,
                                   @RequestParam Long moduleId,
                                   @RequestParam String title,
                                   @RequestParam String description,
                                   RedirectAttributes ra) {

        Assignment a = assignmentRepo.findById(id).orElse(null);
        Module m = moduleRepo.findById(moduleId).orElse(null);

        if (a != null && m != null) {
            a.setTitle(title);
            a.setDescription(description);
            a.setModule(m);
            assignmentRepo.save(a);
        }

        ra.addAttribute("assignmentId", id);
        ra.addAttribute("msg", "Assignment updated successfully!");
        return "redirect:/instructor/edit";
    }

    // ================= UPDATE QUIZ =================
    @PostMapping("/quiz")
    public String updateQuiz(@RequestParam Long id,
                             @RequestParam Long moduleId,
                             @RequestParam String question,
                             @RequestParam String answer,
                             RedirectAttributes ra) {

        Quiz q = quizRepo.findById(id).orElse(null);
        Module m = moduleRepo.findById(moduleId).orElse(null);

        if (q != null && m != null) {
            q.setQuestion(question);
            q.setAnswer(answer);
            q.setModule(m);
            quizRepo.save(q);
        }

        ra.addAttribute("quizId", id);
        ra.addAttribute("msg", "Quiz updated successfully!");
        return "redirect:/instructor/edit";
    }

    // ================= UPDATE NOTES =================
    @PostMapping("/notes")
    public String updateNotes(@RequestParam Long id,
                              @RequestParam Long moduleId,
                              @RequestParam String title,
                              @RequestParam String content,
                              RedirectAttributes ra) {

        Notes n = notesRepo.findById(id).orElse(null);
        Module m = moduleRepo.findById(moduleId).orElse(null);

        if (n != null && m != null) {
            n.setTitle(title);
            n.setContent(content);
            n.setModule(m);
            notesRepo.save(n);
        }

        ra.addAttribute("notesId", id);
        ra.addAttribute("msg", "Notes updated successfully!");
        return "redirect:/instructor/edit";
    }
}
