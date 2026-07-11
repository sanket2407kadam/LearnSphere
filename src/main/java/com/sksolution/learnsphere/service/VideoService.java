package com.sksolution.learnsphere.service;

import com.sksolution.learnsphere.entity.Video;
import com.sksolution.learnsphere.repository.VideoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class VideoService {

    @Autowired
    private VideoRepository videoRepository;

    public void save(Video video) {
        videoRepository.save(video);
    }
}
