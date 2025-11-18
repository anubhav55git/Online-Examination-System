package com.iet.onlineExaminationSystem.entity;

import jakarta.persistence.*;
import java.sql.Date;
import java.time.LocalTime;
import java.util.*;

@Entity
public class Exam {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String examName;

    @Column(nullable = false)
    private Date examDate;

    @Column(nullable = false) 
    private LocalTime startTime;
    
    @Column(nullable = false)
    private int duration; // in minutes

    @Column(nullable = false)
    private int totalMarks;

    @Transient
    private String status;

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    // Relation with Year
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "year_id", nullable = false)
    private Year year;

    // Relation with Department
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "department_id", nullable = false)
    private Department department;

    // Relation with Questions
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
        name = "exam_questions",
        joinColumns = @JoinColumn(name = "exam_id"),
        inverseJoinColumns = @JoinColumn(name = "question_id")
    )
    private List<Question> questions ;


    // ---------- NEW FIELD (NOT STORED IN DATABASE) ----------
    @Transient
    public int getTotalQuestions() {
        return (questions != null) ? questions.size() : 0;
    }
    //----------------------------------------------------------


    // ----- Constructors -----
    public Exam() {}

    public Exam(String examName, Date examDate, int duration, int totalMarks,
                Year year, Department department) {
        this.examName = examName;
        this.examDate = examDate;
        this.duration = duration;
        this.totalMarks = totalMarks;
        this.year = year;
        this.department = department;
    }

    // ----- Getters & Setters -----
    public Long getId() {
        return id;
    }

    public LocalTime getStartTime() {
		return startTime;
	}


	public void setStartTime(LocalTime startTime) {
		this.startTime = startTime;
	}


	public String getExamName() {
        return examName;
    }

    public void setExamName(String examName) {
        this.examName = examName;
    }

    public Date getExamDate() {
        return examDate;
    }

    public void setExamDate(Date examDate) {
        this.examDate = examDate;
    }

    public int getDuration() {
        return duration;
    }

    public void setDuration(int duration) {
        this.duration = duration;
    }

    public int getTotalMarks() {
        return totalMarks;
    }

    public void setTotalMarks(int totalMarks) {
        this.totalMarks = totalMarks;
    }

    public Year getYear() {
        return year;
    }

    public void setYear(Year year) {
        this.year = year;
    }

    public Department getDepartment() {
        return department;
    }

    public void setDepartment(Department department) {
        this.department = department;
    }

    public List<Question> getQuestions() {
        return questions;
    }

    public void setQuestions(List<Question> questions) {
        this.questions = questions;
    }

    // ----- Helper methods -----
    public void addQuestion(Question question) {
        this.questions.add(question);
    }

    public void removeQuestion(Question question) {
        this.questions.remove(question);
    }
    
}
