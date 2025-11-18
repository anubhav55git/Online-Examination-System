package com.iet.onlineExaminationSystem.service.adminimpl;

import java.util.*;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.*;
import com.iet.onlineExaminationSystem.repository.DepartmentRepository;
import com.iet.onlineExaminationSystem.service.admin.AdminDepartmentService;

@Service
public class AdminDepartmentServiceImpl implements AdminDepartmentService {

	@Autowired
	DepartmentRepository departmentRepository;
	@Override
	public List<Department> getAllDepartments() {
	
		return departmentRepository.findAll();
	}

	@Override
	public void addDepartment(String name) {
		Department department = new Department(name);
        departmentRepository.save(department);
		
	}

	@Override
	public void editDepartment(Long id, String newName) {
		  departmentRepository.findById(id).ifPresent(department -> {
	            department.setName(newName);
	            departmentRepository.save(department);
	        });
		
	}

	@Override
	public void deleteDepartment(Long id) {
		  departmentRepository.deleteById(id);
		
	}

   
}

