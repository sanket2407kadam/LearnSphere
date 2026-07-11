package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.*;
import com.sksolution.learnsphere.entity.Module;
import com.sksolution.learnsphere.repository.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/view")
public class CourseViewController {

    @Autowired private CourseRepository courseRepo;
    @Autowired private ModuleRepository moduleRepo;
    @Autowired private VideoRepository videoRepo;
    @Autowired private AssignmentRepository assignmentRepo;
    @Autowired private NotesRepository notesRepo;
    @Autowired private QuizRepository quizRepo;
    @Autowired private UserVideoProgressRepository progressRepo;

    // ================= VIEW COURSE =================
    @GetMapping("/course/{courseId}")
    public String viewCourse(@PathVariable Long courseId, Model model, HttpSession session) {
        Course course = courseRepo.findById(courseId).orElse(null);
        if(course == null) return "redirect:/error";

        List<Module> modules = moduleRepo.findByCourseId(courseId);

        loadAllModuleContent(modules, model, session);

        model.addAttribute("course", course);
        model.addAttribute("modules", modules);

        return "course-view";
    }

    // ================= VIEW SPECIFIC MODULE =================
    @GetMapping("/course/{courseId}/module/{moduleId}")
    public String viewModule(@PathVariable Long courseId,
                             @PathVariable Long moduleId,
                             Model model,
                             HttpSession session) {

        Course course = courseRepo.findById(courseId).orElse(null);
        Module selectedModule = moduleRepo.findById(moduleId).orElse(null);
        if(course == null || selectedModule == null) return "redirect:/error";

        List<Module> modules = moduleRepo.findByCourseId(courseId);

        loadAllModuleContent(modules, model, session);

        model.addAttribute("course", course);
        model.addAttribute("modules", modules);
        model.addAttribute("selectedModule", selectedModule);

        return "course-view";
    }

    // ================= LOAD ALL MODULE CONTENT =================
    private void loadAllModuleContent(List<Module> modules, Model model, HttpSession session){
        User user = (User) session.getAttribute("loggedUser");

        Map<Long, List<Video>> moduleVideosMap = new HashMap<>();
        Map<Long, List<Assignment>> moduleAssignmentsMap = new HashMap<>();
        Map<Long, List<Notes>> moduleNotesMap = new HashMap<>();
        Map<Long, List<Quiz>> moduleQuizzesMap = new HashMap<>();
        Map<Long, Set<Long>> watchedVideosMap = new HashMap<>();

        for(Module m : modules){
            // Videos
            List<Video> videos = videoRepo.findByModuleId(m.getId());
            for(Video v : videos){
                v.setVideoUrl(toEmbed(v.getVideoUrl()));
            }
            moduleVideosMap.put(m.getId(), videos);

            // Assignments
            moduleAssignmentsMap.put(m.getId(), assignmentRepo.findByModuleId(m.getId()));

            // Notes
            moduleNotesMap.put(m.getId(), notesRepo.findByModuleId(m.getId()));

            // Quizzes
            moduleQuizzesMap.put(m.getId(), quizRepo.findByModuleId(m.getId()));

            // Progress
            if(user != null){
                List<UserVideoProgress> watched = progressRepo.findByUserAndVideoIn(user, videos);
                Set<Long> watchedIds = watched.stream().map(vp -> vp.getVideo().getId()).collect(Collectors.toSet());
                watchedVideosMap.put(m.getId(), watchedIds);
            }
        }

        model.addAttribute("moduleVideosMap", moduleVideosMap);
        model.addAttribute("moduleAssignmentsMap", moduleAssignmentsMap);
        model.addAttribute("moduleNotesMap", moduleNotesMap);
        model.addAttribute("moduleQuizzesMap", moduleQuizzesMap);
        model.addAttribute("watchedVideosMap", watchedVideosMap);
    }

    // ================= MARK VIDEO WATCHED =================
    @PostMapping("/video/{videoId}/watch")
    @ResponseBody
    public String markVideoWatched(@PathVariable Long videoId, HttpSession session){
        User user = (User) session.getAttribute("loggedUser");
        if(user == null) return "ERROR";

        Video video = videoRepo.findById(videoId).orElse(null);
        if(video == null) return "ERROR";

        Optional<UserVideoProgress> existing = progressRepo.findByUserAndVideo(user, video);
        if(existing.isEmpty()){
            UserVideoProgress uvp = new UserVideoProgress();
            uvp.setUser(user);
            uvp.setVideo(video);
            uvp.setWatched(true);
            uvp.setWatchedAt(LocalDateTime.now());
            progressRepo.save(uvp);
        }

        // Check if all videos in all modules watched
        List<Module> modules = moduleRepo.findByCourseId(video.getModule().getCourse().getId());
        boolean allWatched = true;
        for(Module m : modules){
            List<Video> vids = videoRepo.findByModuleId(m.getId());
            List<UserVideoProgress> watched = progressRepo.findByUserAndVideoIn(user, vids);
            if(watched.size() < vids.size()) allWatched = false;
        }

        return allWatched ? "SHOW_EXAM" : "OK";
    }

    // ================= FINAL EXAM =================
    @GetMapping("/course/{courseId}/final-exam")
    public String finalExam(@PathVariable Long courseId, Model model){
        Course course = courseRepo.findById(courseId).orElse(null);
        if(course == null) return "redirect:/error";

        model.addAttribute("course", course);
        // TODO: Load final exam questions here
        return "final-exam";
    }

    // ================= YOUTUBE EMBED =================
    private String toEmbed(String url){
        if(url == null || url.trim().isEmpty()) return null;
        if(url.contains("youtube.com/embed/")) return url.split("\\?")[0];
        if(url.contains("watch?v=")) return "https://www.youtube.com/embed/"+url.substring(url.indexOf("watch?v=")+8).split("&")[0];
        if(url.contains("youtu.be/")) return "https://www.youtube.com/embed/"+url.substring(url.lastIndexOf("/")+1).split("\\?")[0];
        return null;
    }
}
