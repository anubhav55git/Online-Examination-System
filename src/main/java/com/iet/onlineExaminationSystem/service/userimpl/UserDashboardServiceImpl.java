package com.iet.onlineExaminationSystem.service.userimpl;

import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.service.user.UserDashboardService;

import jakarta.servlet.http.HttpSession;

@Service
public class UserDashboardServiceImpl implements UserDashboardService{
	private static final String STUDENT_SESSION_KEY = "student";

    @Override
    public Student getLoggedInStudent(HttpSession session) {
        return (Student) session.getAttribute(STUDENT_SESSION_KEY);
    }

    @Override
    public boolean isLoggedIn(HttpSession session) {
        return getLoggedInStudent(session) != null;
    }
}
