package com.iet.onlineExaminationSystem.service.admin;

import java.util.List;

import com.iet.onlineExaminationSystem.entity.Exam;
import com.iet.onlineExaminationSystem.entity.Question;

public interface AdminExamService {
List<Exam> getAllExams();
    
    void addExam(String examName, String examDate, String startTime,
                 int duration, int totalMarks, Long yearId, Long departmentId);

    void editExam(Long id, String examName, String examDate, String startTime,
                  int duration, int totalMarks, Long yearId, Long departmentId);

    void deleteExam(Long id);

    Exam getExamById(Long examId);

    List<Question> getQuestionsForExam(Long examId);

    List<Question> getAvailableQuestionsForExam(Long examId);

    void addQuestionsToExam(Long examId, List<Long> questionIds);

    void removeQuestionFromExam(Long examId, Long questionId);

    void editQuestion(Long questionId, String questionText);
}
