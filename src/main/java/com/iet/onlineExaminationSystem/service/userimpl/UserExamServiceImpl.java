package com.iet.onlineExaminationSystem.service.userimpl;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.Exam;
import com.iet.onlineExaminationSystem.entity.Question;
import com.iet.onlineExaminationSystem.entity.Result;
import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.repository.ExamRepository;
import com.iet.onlineExaminationSystem.repository.ResultRepository;
import com.iet.onlineExaminationSystem.service.user.UserExamService;

import java.time.*;
import java.util.List;

@Service
public class UserExamServiceImpl implements UserExamService {

    @Autowired
    private ExamRepository examRepository;


    @Autowired
    private ResultRepository resultRepository;

    private static final ZoneId ZONE_ID = ZoneId.of("Asia/Kolkata");

    @Override
    public List<Exam> getAvailableExamsForStudent(Student student) {
        List<Exam> exams = examRepository.findByDepartmentAndYear(student.getDepartment(), student.getYear());

        LocalDateTime now = LocalDateTime.now(ZONE_ID);

        for (Exam exam : exams) {
            LocalDate examDate = exam.getExamDate().toLocalDate();
            LocalTime startTime = exam.getStartTime();
            LocalDateTime examStart = LocalDateTime.of(examDate, startTime);
            LocalDateTime examEnd = examStart.plusMinutes(exam.getDuration());

            if (now.isBefore(examStart)) {
                exam.setStatus("UPCOMING");
            } else if (now.isAfter(examEnd)) {
                exam.setStatus("ENDED");
            } else {
                exam.setStatus("LIVE");
            }
        }

        return exams;
    }

    @Override
    public Exam getExamById(Long examId) {
        return examRepository.findById(examId).orElse(null);
    }

    @Override
    @Transactional
    public boolean beginExam(Long examId, Student student, HttpSession session) {
        if (student == null) return false;

        Exam exam = examRepository.findByIdWithQuestions(examId).orElse(null);
        if (exam == null) return false;

        LocalDate examDate = exam.getExamDate().toLocalDate();
        LocalTime examStartTime = exam.getStartTime();
        LocalDateTime now = LocalDateTime.now(ZONE_ID);

        LocalDateTime examStartDateTime = LocalDateTime.of(examDate, examStartTime);
        LocalDateTime examEndDateTime = examStartDateTime.plusMinutes(exam.getDuration());

        if (now.isBefore(examStartDateTime)) {
            System.out.println("Exam has not started yet.");
            return false;
        } else if (now.isAfter(examEndDateTime)) {
            System.out.println("Exam time has passed.");
            return false;
        }

        session.setAttribute("currentExam", exam);
        session.setAttribute("examStartTime", now);
        return true;
    }

    @Override
    public List<Question> getQuestionsForExam(Exam exam) {
        return exam != null ? exam.getQuestions() : null;
    }

    @Override
    public boolean submitExam(Long examId, Student student, HttpServletRequest request, HttpSession session) {
        if (student == null) return false;

        Exam exam = examRepository.findByIdWithQuestions(examId).orElse(null);
        if (exam == null) return false;

        List<Question> questions = exam.getQuestions();
        LocalDateTime startTime = (LocalDateTime) session.getAttribute("examStartTime");
        LocalDateTime endTime = LocalDateTime.now(ZONE_ID);

        long timeTaken = Duration.between(startTime, endTime).toSeconds();
        boolean timedOut = timeTaken > exam.getDuration() * 60;

        int correctCount = 0, attemptedCount = 0;
        for (Question q : questions) {
            String answer = request.getParameter("q" + q.getId());
            if (answer != null && !answer.isBlank()) {
                attemptedCount++;
                if (answer.trim().equalsIgnoreCase(q.getCorrectAnswer())) {
                    correctCount++;
                }
            }
        }

        double obtainedMarks = ((double) correctCount / questions.size()) * exam.getTotalMarks();

        Result result = new Result();
        result.setExam(exam);
        result.setStudent(student);
        result.setCorrect(correctCount);
        result.setAttempted(attemptedCount);
        result.setTotalQuestions(questions.size());
        result.setTotalMarks(exam.getTotalMarks());
        result.setObtainedMarks(obtainedMarks);
        result.setTimeTakenSeconds(timeTaken);
        result.setTimedOut(timedOut);
        result.setSubmittedAt(LocalDateTime.now());

        resultRepository.save(result);

        session.removeAttribute("currentExam");
        session.removeAttribute("examStartTime");
        return true;
    }
}
