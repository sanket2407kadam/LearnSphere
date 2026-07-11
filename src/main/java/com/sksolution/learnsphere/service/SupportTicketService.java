package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.SupportTicket;
import com.sksolution.learnsphere.repository.SupportTicketRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SupportTicketService {

    private final SupportTicketRepository repository;

    public SupportTicketService(SupportTicketRepository repository) {
        this.repository = repository;
    }

    public void saveTicket(SupportTicket ticket) {
        repository.save(ticket);
    }

    public List<SupportTicket> getUserTickets(String email) {
        return repository.findByUserEmail(email);
    }

    public List<SupportTicket> getAllTickets() {
        return repository.findAll();
    }
}
