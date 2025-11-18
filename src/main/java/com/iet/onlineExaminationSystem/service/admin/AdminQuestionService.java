package com.iet.onlineExaminationSystem.service.admin;

import java.util.List;

import com.iet.onlineExaminationSystem.entity.Question;

public interface AdminQuestionService {
	List<Question> getAllQuestions();

    void addQuestion(String questionText, String optionA, String optionB, String optionC,
                     String optionD, String correctAnswer, Long yearId, Long departmentId);

    void editQuestion(Long id, String questionText, String optionA, String optionB,
                      String optionC, String optionD, String correctAnswer,
                      Long yearId, Long departmentId);

    void deleteQuestion(Long id);
}
