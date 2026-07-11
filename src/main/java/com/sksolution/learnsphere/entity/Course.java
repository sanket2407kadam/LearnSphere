package com.sksolution.learnsphere.entity;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "courses")
public class Course {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String title;
    private String category;

    @Column(columnDefinition = "TEXT")
    private String description;

    private double price;
    private String instructor;

    @Column(columnDefinition = "TEXT")
    private String imageUrl;   // ONLINE IMAGE

    private String duration;   // Added duration field

    @OneToMany(mappedBy = "course", cascade = CascadeType.ALL)
    private List<Module> modules;

    @Column(name = "active")
    private Boolean active = true; // default true

    public Boolean getActive() { return active; }
    public void setActive(Boolean active) { this.active = active; }

    private Boolean deletable = true; // existing field

    public Boolean getDeletable() {
        return deletable;
    }

    public void setDeletable(Boolean deletable) {
        this.deletable = deletable;
    }

    public Course() {
    }

    public Course(Long id, String title, String category, String description, double price,
                  String instructor, String imageUrl, String duration, List<Module> modules) {
        this.id = id;
        this.title = title;
        this.category = category;
        this.description = description;
        this.price = price;
        this.instructor = instructor;
        this.imageUrl = imageUrl;
        this.duration = duration;
        this.modules = modules;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getInstructor() { return instructor; }
    public void setInstructor(String instructor) { this.instructor = instructor; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }

    public List<Module> getModules() { return modules; }
    public void setModules(List<Module> modules) { this.modules = modules; }

    // Safe toString: only basic fields, no collections
    @Override
    public String toString() {
        return "Course{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", category='" + category + '\'' +
                ", description='" + description + '\'' +
                ", price=" + price +
                ", instructor='" + instructor + '\'' +
                ", imageUrl='" + imageUrl + '\'' +
                ", duration='" + duration + '\'' +
                '}';
    }
}
