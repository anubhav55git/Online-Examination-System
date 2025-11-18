package com.iet.onlineExaminationSystem.service.admin;

import java.util.List;
import java.util.Map;

import com.iet.onlineExaminationSystem.entity.*;

public interface AdminDashboardService {

    List<Student> getAllStudents();

    List<Department> getAllDepartments();

    List<Year> getAllYears();

    List<Question> getAllQuestions();

    List<Exam> getAllExams();

    List<Exam> getUpcomingExams();

    Map<String, Integer> getDepartmentStrength();

    Map<String, List<Integer>> getAnalyticsData();

    Map<String, Object> getSystemStats();
}
