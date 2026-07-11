package com.sksolution.learnsphere.repository;

import com.sksolution.learnsphere.entity.Video;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface VideoRepository extends JpaRepository<Video, Long> {

    // NATIVE QUERY — ALWAYS WORKS
    @Query(value = "SELECT * FROM videos WHERE module_id = :moduleId", nativeQuery = true)
    List<Video> findVideosByModule(@Param("moduleId") Long moduleId);

    List<Video> findByModuleId(Long moduleId);

    Video findByIdAndModuleId(Long videoId, Long moduleId);

    List<Video> findByModuleIdIn(List<Long> list);
}
