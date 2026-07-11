package com.sksolution.learnsphere.entity;

import jakarta.persistence.*;

@Entity
@Table(
        name = "user_courses",
        uniqueConstraints = {
                @UniqueConstraint(columnNames = {"user_id", "course_id"})
        }
)
public class UserCourse {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // ❗ NO CASCADE HERE (VERY IMPORTANT)
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    // ❗ NO CASCADE HERE (VERY IMPORTANT)
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @Column(nullable = false)
    private Integer progress = 0;
    @Column(name = "active")
    private Boolean active = true; // default true

    public Boolean getActive() { return active; }
    public void setActive(Boolean active) { this.active = active; }


    public UserCourse() {}

    @PrePersist
    public void prePersist() {
        if (progress == null) {
            progress = 0;
        }
    }

    // getters & setters
    public Long getId() {
        return id;
    }

    public User getUser() {
        return user;
    }

    public Course getCourse() {
        return course;
    }

    public Integer getProgress() {
        return progress;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public void setCourse(Course course) {
        this.course = course;
    }

    public void setProgress(Integer progress) {
        this.progress = progress;
    }
}
