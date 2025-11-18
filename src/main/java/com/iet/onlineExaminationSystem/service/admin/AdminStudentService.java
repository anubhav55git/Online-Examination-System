package com.iet.onlineExaminationSystem.service.admin;

import java.util.List;

import com.iet.onlineExaminationSystem.entity.Student;

public interface AdminStudentService {
	 List<Student> getAllStudents();

	    void addStudent(String name, String email, String password, Long yearId, Long departmentId);

	    void editStudent(Long id, String name, String email, String password,
	                     Long yearId, Long departmentId);

	    void deleteStudent(Long id);
}
