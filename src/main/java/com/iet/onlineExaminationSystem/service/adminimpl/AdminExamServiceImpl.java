package com.iet.onlineExaminationSystem.service.adminimpl;



import java.sql.Date;
import java.time.LocalTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.Exam;
import com.iet.onlineExaminationSystem.entity.Question;
import com.iet.onlineExaminationSystem.repository.DepartmentRepository;
import com.iet.onlineExaminationSystem.repository.ExamRepository;
import com.iet.onlineExaminationSystem.repository.QuestionRepository;
import com.iet.onlineExaminationSystem.repository.YearRepository;
import com.iet.onlineExaminationSystem.service.admin.AdminExamService;

@Service
public class AdminExamServiceImpl implements AdminExamService {

	@Autowired private ExamRepository examRepository;
    @Autowired private YearRepository yearRepository;
    @Autowired private DepartmentRepository departmentRepository;
    @Autowired private QuestionRepository questionRepository;

    @Override
    public List<Exam> getAllExams() {
        return examRepository.findAll();
    }

    @Override
    public void addExam(String examName, String examDate, String startTime,
                        int duration, int totalMarks, Long yearId, Long departmentId) {

        Exam exam = new Exam();
        exam.setExamName(examName);
        exam.setExamDate(Date.valueOf(examDate));
        exam.setStartTime(LocalTime.parse(startTime));
        exam.setDuration(duration);
        exam.setTotalMarks(totalMarks);
        exam.setYear(yearRepository.findById(yearId).orElse(null));
        exam.setDepartment(departmentRepository.findById(departmentId).orElse(null));

        examRepository.save(exam);
    }

    @Override
    public void editExam(Long id, String examName, String examDate, String startTime,
                         int duration, int totalMarks, Long yearId, Long departmentId) {

        Exam exam = examRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Invalid exam ID"));

        exam.setExamName(examName);
        exam.setExamDate(Date.valueOf(examDate));
        exam.setStartTime(LocalTime.parse(startTime));
        exam.setDuration(duration);
        exam.setTotalMarks(totalMarks);
        exam.setYear(yearRepository.findById(yearId).orElse(null));
        exam.setDepartment(departmentRepository.findById(departmentId).orElse(null));

        examRepository.save(exam);
    }

    @Override
    public void deleteExam(Long id) {
        if (examRepository.existsById(id)) {
            examRepository.deleteById(id);
        } else {
            throw new IllegalArgumentException("Exam not found for delete");
        }
    }

    @Override
    public Exam getExamById(Long examId) {
        return examRepository.findById(examId)
                .orElseThrow(() -> new IllegalArgumentException("Invalid exam ID"));
    }

    @Override
    public List<Question> getQuestionsForExam(Long examId) {
        return getExamById(examId).getQuestions();
    }

    @Override
    public List<Question> getAvailableQuestionsForExam(Long examId) {
        Exam exam = getExamById(examId);

        return questionRepository.findByYearIdAndDepartmentId(
                exam.getYear().getId(),
                exam.getDepartment().getId());
    }

    @Override
    public void addQuestionsToExam(Long examId, List<Long> questionIds) {
        if (questionIds == null || questionIds.isEmpty()) return;

        Exam exam = getExamById(examId);
        List<Question> selectedQuestions = questionRepository.findAllById(questionIds);

        for (Question q : selectedQuestions) {
            if (!exam.getQuestions().contains(q)) {
                exam.getQuestions().add(q);
            }
        }
        examRepository.save(exam);
    }

    @Override
    public void removeQuestionFromExam(Long examId, Long questionId) {
        Exam exam = getExamById(examId);
        Question question = questionRepository.findById(questionId)
                .orElseThrow(() -> new IllegalArgumentException("Invalid question ID"));

        exam.getQuestions().remove(question);
        examRepository.save(exam);
    }

    @Override
    public void editQuestion(Long questionId, String questionText) {
        Question question = questionRepository.findById(questionId)
                .orElseThrow(() -> new IllegalArgumentException("Invalid question ID"));
        question.setQuestionText(questionText);
        questionRepository.save(question);
    }


   
}

