package com.iet.onlineExaminationSystem.service.user;

import com.iet.onlineExaminationSystem.entity.Student;

import jakarta.servlet.http.HttpSession;

public interface UserDashboardService {
	
	 Student getLoggedInStudent(HttpSession session);

	    boolean isLoggedIn(HttpSession session);
}
