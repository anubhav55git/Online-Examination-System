package com.iet.onlineExaminationSystem.entity;

import jakarta.persistence.*;
import java.util.List;

@Entity
public class Department {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	private String name;

	
	@OneToMany(mappedBy = "department", cascade = CascadeType.ALL)
	private List<Student> students;

	
	@OneToMany(mappedBy = "department", cascade = CascadeType.ALL)
	private List<Question> questions;

	public Department() {
	}

	public Department(String name) {
		this.name = name;
	}

	
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public List<Student> getStudents() {
		return students;
	}

	public void setStudents(List<Student> students) {
		this.students = students;
	}

	public List<Question> getQuestions() {
		return questions;
	}

	public void setQuestions(List<Question> questions) {
		this.questions = questions;
	}
}
