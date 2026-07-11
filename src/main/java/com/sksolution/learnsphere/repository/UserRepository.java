package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.Role;
import com.sksolution.learnsphere.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {

    User findByEmail(String email);


    List<User> findByRole(Role role);

}
