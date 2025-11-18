package com.iet.onlineExaminationSystem.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.iet.onlineExaminationSystem.entity.Exam;
import com.iet.onlineExaminationSystem.entity.Result;
import com.iet.onlineExaminationSystem.entity.Student;

public interface ExamsResultRepository extends JpaRepository<Result, Long> {
    List<Result> findByStudentId(Long studentId);
    List<Result> findByExamId(Long examId);
 // returns true when a result row already exists for this exam+student
    boolean existsByExamAndStudent(Exam exam, Student student);

    // optional: count of attempts
    int countByExamAndStudent(Exam exam, Student student);
}


