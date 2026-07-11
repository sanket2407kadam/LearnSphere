package com.sksolution.learnsphere.admin.controller;

import com.sksolution.learnsphere.entity.SupportTicket;
import com.sksolution.learnsphere.repository.SupportTicketRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
public class AdminSupportTicketController {

    @Autowired
    private SupportTicketRepository supportTicketRepository;

    // 🔹 View all support tickets
    @GetMapping("/support")
    public String viewTickets(Model model) {
        model.addAttribute("tickets", supportTicketRepository.findAll());
        return "admin-support-tickets";  // JSP file name
    }

    // 🔹 Update ticket status
    @PostMapping("/update-ticket-status")
    public String updateStatus(
            @RequestParam Long id,
            @RequestParam String status,
            RedirectAttributes redirectAttributes) {

        SupportTicket ticket = supportTicketRepository.findById(id).orElse(null);

        if (ticket != null) {
            ticket.setStatus(status);
            supportTicketRepository.save(ticket);
            redirectAttributes.addFlashAttribute("success", "Ticket status updated successfully!");
        } else {
            redirectAttributes.addFlashAttribute("error", "Ticket not found.");
        }

        // Correct redirect to the support tickets page
        return "redirect:/admin/support";
    }

    // 🔹 Delete ticket
    @GetMapping("/delete-ticket/{id}")
    public String deleteTicket(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        if (supportTicketRepository.existsById(id)) {
            supportTicketRepository.deleteById(id);
            redirectAttributes.addFlashAttribute("success", "Ticket deleted successfully!");
        } else {
            redirectAttributes.addFlashAttribute("error", "Ticket not found.");
        }

        // Correct redirect to the support tickets page
        return "redirect:/admin/support";
    }
}
