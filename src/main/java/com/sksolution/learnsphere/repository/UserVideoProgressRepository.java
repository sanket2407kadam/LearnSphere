package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.UserVideoProgress;
import com.sksolution.learnsphere.entity.User;
import com.sksolution.learnsphere.entity.Video;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface UserVideoProgressRepository extends JpaRepository<UserVideoProgress, Long> {
    List<UserVideoProgress> findByUserAndVideoIn(User user, List<Video> videos);
    Optional<UserVideoProgress> findByUserAndVideo(User user, Video video);
}
