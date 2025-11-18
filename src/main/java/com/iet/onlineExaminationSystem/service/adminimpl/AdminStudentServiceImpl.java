package com.iet.onlineExaminationSystem.service.adminimpl;

import java.util.*;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.*;
import com.iet.onlineExaminationSystem.repository.DepartmentRepository;
import com.iet.onlineExaminationSystem.repository.StudentRepository;
import com.iet.onlineExaminationSystem.repository.YearRepository;
import com.iet.onlineExaminationSystem.service.admin.AdminStudentService;

@Service
public class AdminStudentServiceImpl implements AdminStudentService {
	@Autowired
	private StudentRepository studentRepository;
	@Autowired
	private YearRepository yearRepository;
	@Autowired
	private DepartmentRepository departmentRepository;

	@Override
	public List<Student> getAllStudents() {
		return studentRepository.findAll();
	}

	@Override
	public void addStudent(String name, String email, String password, Long yearId, Long deptId) {
		Year year = yearRepository.findById(yearId).orElse(null);
		Department department = departmentRepository.findById(deptId).orElse(null);

		if (year != null && department != null) {
			Student student = new Student(name.trim(), email.trim().toLowerCase(), password.trim(), // plain text
																									// password
					year, department);
			studentRepository.save(student);
		}
	}

	@Override
	public void editStudent(Long id, String name, String email, String password, Long yearId, Long deptId) {
		studentRepository.findById(id).ifPresent(existing -> {
			existing.setName(name.trim());
			existing.setEmail(email.trim().toLowerCase());

			yearRepository.findById(yearId).ifPresent(existing::setYear);
			departmentRepository.findById(deptId).ifPresent(existing::setDepartment);

			if (password != null && !password.isBlank()) {
				existing.setPassword(password.trim());
			}

			studentRepository.save(existing);
		});
	}

	@Override
	public void deleteStudent(Long id) {
		studentRepository.deleteById(id);
	}

}
