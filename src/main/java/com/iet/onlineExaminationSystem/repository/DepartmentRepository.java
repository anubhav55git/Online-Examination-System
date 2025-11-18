package com.iet.onlineExaminationSystem.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.iet.onlineExaminationSystem.entity.Department;

public interface DepartmentRepository extends JpaRepository<Department, Long> {
}
