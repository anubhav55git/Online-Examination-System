package com.iet.onlineExaminationSystem.service.adminimpl;

import java.util.*;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.*;
import com.iet.onlineExaminationSystem.repository.DepartmentRepository;
import com.iet.onlineExaminationSystem.repository.QuestionRepository;
import com.iet.onlineExaminationSystem.repository.YearRepository;
import com.iet.onlineExaminationSystem.service.admin.AdminQuestionService;

@Service
public class AdminQuestionServiceImpl implements AdminQuestionService {
	@Autowired private QuestionRepository questionRepository;
    @Autowired private YearRepository yearRepository;
    @Autowired private DepartmentRepository departmentRepository;

    @Override
    public List<Question> getAllQuestions() {
        return questionRepository.findAll();
    }

    @Override
    public void addQuestion(String questionText, String optionA, String optionB, String optionC,
                            String optionD, String correctAnswer, Long yearId, Long departmentId) {

        yearRepository.findById(yearId).ifPresent(year ->
            departmentRepository.findById(departmentId).ifPresent(dept -> {
                Question question = new Question(questionText, optionA, optionB, optionC,
                        optionD, correctAnswer, year, dept);
                questionRepository.save(question);
            })
        );
    }

    @Override
    public void editQuestion(Long id, String questionText, String optionA, String optionB,
                             String optionC, String optionD, String correctAnswer,
                             Long yearId, Long departmentId) {

        questionRepository.findById(id).ifPresent(question -> {
            question.setQuestionText(questionText);
            question.setOptionA(optionA);
            question.setOptionB(optionB);
            question.setOptionC(optionC);
            question.setOptionD(optionD);
            question.setCorrectAnswer(correctAnswer);

            yearRepository.findById(yearId).ifPresent(question::setYear);
            departmentRepository.findById(departmentId).ifPresent(question::setDepartment);

            questionRepository.save(question);
        });
    }

    @Override
    public void deleteQuestion(Long id) {
        questionRepository.deleteById(id);
    }
	
   
}

