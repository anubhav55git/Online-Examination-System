package com.iet.onlineExaminationSystem.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.iet.onlineExaminationSystem.entity.Department;
import com.iet.onlineExaminationSystem.entity.Exam;
import com.iet.onlineExaminationSystem.entity.Year;

@Repository
public interface ExamRepository extends JpaRepository<Exam, Long> {
	List<Exam> findByDepartmentAndYear(Department department, Year year);
	
	 @Query("SELECT e FROM Exam e LEFT JOIN FETCH e.questions WHERE e.id = :id")
	    Optional<Exam> findByIdWithQuestions(@Param("id") Long id);
	
}
