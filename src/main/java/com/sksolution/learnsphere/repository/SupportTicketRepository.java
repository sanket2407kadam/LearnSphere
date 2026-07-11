package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.SupportTicket;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface SupportTicketRepository extends JpaRepository<SupportTicket, Long> {

    List<SupportTicket> findByUserEmail(String userEmail);
}
