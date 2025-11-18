package com.iet.onlineExaminationSystem.entity;

import jakarta.persistence.*;
import java.util.List;

@Entity
public class Year {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	private String yearName;

	@OneToMany(mappedBy = "year", cascade = CascadeType.ALL)
	private List<Student> students;

	@OneToMany(mappedBy = "year", cascade = CascadeType.ALL)
	private List<Question> questions;

	public Year() {
	}

	public Year(String yearName) {
		this.yearName = yearName;
	}

	// ----- Getters & Setters -----
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getYearName() {
		return yearName;
	}

	public void setYearName(String yearName) {
		this.yearName = yearName;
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
