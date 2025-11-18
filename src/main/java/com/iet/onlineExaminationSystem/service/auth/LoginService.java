package com.iet.onlineExaminationSystem.service.auth;

import com.iet.onlineExaminationSystem.entity.Student;

import jakarta.servlet.http.HttpSession;

public interface LoginService {

	boolean authenticateAdmin(String email, String password, HttpSession session);

    Student authenticateStudent(String email, String password, HttpSession session);

    void logout(HttpSession session);
}
