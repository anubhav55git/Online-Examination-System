package com.iet.onlineExaminationSystem.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.iet.onlineExaminationSystem.entity.Exam;
import com.iet.onlineExaminationSystem.entity.Result;
import com.iet.onlineExaminationSystem.entity.Student;

public interface ResultRepository extends JpaRepository<Result, Long> {
    boolean existsByExamAndStudent(Exam exam, Student student);
    List<Result> findByStudentOrderBySubmittedAtDesc(Student student);
    List<Result> findTop1ByStudentOrderBySubmittedAtDesc(Student student);
}


