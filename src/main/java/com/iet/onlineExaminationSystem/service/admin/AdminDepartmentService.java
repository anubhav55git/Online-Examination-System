package com.iet.onlineExaminationSystem.service.admin;

import java.util.List;

import com.iet.onlineExaminationSystem.entity.Department;

public interface AdminDepartmentService {
	List<Department> getAllDepartments();
    void addDepartment(String name);
    void editDepartment(Long id, String newName);
    void deleteDepartment(Long id);
}
