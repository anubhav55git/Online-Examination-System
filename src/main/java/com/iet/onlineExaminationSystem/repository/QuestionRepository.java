package com.iet.onlineExaminationSystem.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.iet.onlineExaminationSystem.entity.Department;
import com.iet.onlineExaminationSystem.entity.Question;
import com.iet.onlineExaminationSystem.entity.Year;

@Repository
public interface QuestionRepository extends JpaRepository<Question, Long> {
	List<Question> findByYearIdAndDepartmentId(Long yearId, Long departmentId);
	List<Question> findByDepartmentAndYear(Department department, Year year);
	 
	
}
