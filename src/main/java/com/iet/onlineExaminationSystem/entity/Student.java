package com.iet.onlineExaminationSystem.entity;



import jakarta.persistence.*;

@Entity
public class Student {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    private String name;
    private String email;
    private String password;

    @ManyToOne
    @JoinColumn(name = "year_id")
    private Year year;

    @ManyToOne
    @JoinColumn(name = "department_id")
    private Department department;

    // ----- Constructors -----
    public Student() {} // default constructor for JPA

    // Constructor used in controller
    public Student(String name, String email, String password, Year year, Department department) {
        this.name = name;
        this.email = email;
        this.password = password;
        this.year = year;
        this.department = department;
    }

    // ----- Getters & Setters -----
    public Long getId() { return id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public Year getYear() { return year; }
    public void setYear(Year year) { this.year = year; }

    public Department getDepartment() { return department; }
    public void setDepartment(Department department) { this.department = department; }
}