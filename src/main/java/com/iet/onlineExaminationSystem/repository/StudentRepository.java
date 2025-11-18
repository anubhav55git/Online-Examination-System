package com.iet.onlineExaminationSystem.repository;



import org.springframework.data.jpa.repository.JpaRepository;

import com.iet.onlineExaminationSystem.entity.Student;




public interface StudentRepository extends JpaRepository<Student, Long> {
	Student findByEmail(String email);
}
