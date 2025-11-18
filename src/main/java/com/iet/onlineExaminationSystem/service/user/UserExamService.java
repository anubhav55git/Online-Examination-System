package com.iet.onlineExaminationSystem.service.user;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import java.util.List;

import com.iet.onlineExaminationSystem.entity.Exam;
import com.iet.onlineExaminationSystem.entity.Question;
import com.iet.onlineExaminationSystem.entity.Student;

public interface UserExamService {
    List<Exam> getAvailableExamsForStudent(Student student);

    Exam getExamById(Long examId);

    List<Question> getQuestionsForExam(Exam exam);

    boolean beginExam(Long examId, Student student, HttpSession session);

    boolean submitExam(Long examId, Student student, HttpServletRequest request, HttpSession session);
}
