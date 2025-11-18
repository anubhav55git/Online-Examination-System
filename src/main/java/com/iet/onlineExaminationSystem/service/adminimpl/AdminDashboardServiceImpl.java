package com.iet.onlineExaminationSystem.service.adminimpl;
import java.time.LocalDate;
import java.util.*;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.*;
import com.iet.onlineExaminationSystem.repository.*;
import com.iet.onlineExaminationSystem.service.admin.AdminDashboardService;

@Service
public class AdminDashboardServiceImpl implements AdminDashboardService {

    @Autowired private StudentRepository studentRepository;
    @Autowired private DepartmentRepository departmentRepository;
    @Autowired private YearRepository yearRepository;
    @Autowired private QuestionRepository questionRepository;
    @Autowired private ExamRepository examRepository;

    @Override
    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    @Override
    public List<Department> getAllDepartments() {
        return departmentRepository.findAll();
    }

    @Override
    public List<Year> getAllYears() {
        return yearRepository.findAll();
    }

    @Override
    public List<Question> getAllQuestions() {
        return questionRepository.findAll();
    }

    @Override
    public List<Exam> getAllExams() {
        return examRepository.findAll();
    }

    @Override
    public List<Exam> getUpcomingExams() {
        return examRepository.findAll().stream()
                .filter(e -> e.getExamDate().toLocalDate().isAfter(LocalDate.now().minusDays(1)))
                .sorted(Comparator.comparing(Exam::getExamDate))
                .collect(Collectors.toList());
    }

    @Override
    public Map<String, Integer> getDepartmentStrength() {
        List<Student> students = getAllStudents();
        List<Department> departments = getAllDepartments();

        Map<String, Integer> deptStrength = new LinkedHashMap<>();
        departments.forEach(dept ->
                deptStrength.put(
                        dept.getName(),
                        (int) students.stream()
                                .filter(s -> s.getDepartment().getId().equals(dept.getId()))
                                .count()
                )
        );
        return deptStrength;
    }

    @Override
    public Map<String, List<Integer>> getAnalyticsData() {
        List<Student> students = getAllStudents();
        List<Question> questions = getAllQuestions();
        List<Exam> exams = getAllExams();

        Map<String, List<Integer>> analytics = new HashMap<>();
        analytics.put("labels", Arrays.asList(1, 2, 3, 4));
        analytics.put("exams", Arrays.asList(exams.size() - 1, exams.size(), exams.size() + 1, exams.size()));
        analytics.put("students", Arrays.asList(
                students.size() / 4, students.size() / 3, students.size() / 2, students.size()
        ));
        analytics.put("questions", Arrays.asList(
                questions.size() / 2, questions.size() - 3, questions.size(), questions.size() + 2
        ));
        return analytics;
    }

    @Override
    public Map<String, Object> getSystemStats() {
        Map<String, Object> stats = new HashMap<>();
        stats.put("activeSessions", 21);
        stats.put("serverUptime", "5 days 2h");
        stats.put("apiCalls", 3240);
        stats.put("errorCount", 1);
        return stats;
    }
}

