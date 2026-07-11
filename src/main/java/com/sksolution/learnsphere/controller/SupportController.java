package com.sksolution.learnsphere.controller;

import com.sksolution.learnsphere.entity.SupportTicket;
import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.service.SupportTicketService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/support")
public class SupportController {

    private final SupportTicketService supportService;

    public SupportController(SupportTicketService supportService) {
        this.supportService = supportService;
    }

    // ✅ FIX: /support will open support form
    @GetMapping
    public String supportHome() {
        return "redirect:/support/new";
    }

    // ===== SHOW SUPPORT FORM =====
    @GetMapping("/new")
    public String showSupportForm(Model model) {
        model.addAttribute("ticket", new SupportTicket());
        return "support-form";
    }

    // ===== SUBMIT TICKET =====
    @PostMapping("/submit")
    public String submitTicket(@ModelAttribute SupportTicket ticket,
                               HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) {
            return "redirect:/login";
        }

        ticket.setUserEmail(user.getEmail());
        ticket.setStatus("OPEN");

        supportService.saveTicket(ticket);
        return "redirect:/support/my-tickets";
    }

    // ===== USER TICKETS =====
    @GetMapping("/my-tickets")
    public String myTickets(HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) {
            return "redirect:/login";
        }

        model.addAttribute(
                "tickets",
                supportService.getUserTickets(user.getEmail())
        );

        return "my-tickets";
    }
}
