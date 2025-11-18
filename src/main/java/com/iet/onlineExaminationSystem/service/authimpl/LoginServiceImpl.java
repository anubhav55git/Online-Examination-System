package com.iet.onlineExaminationSystem.service.authimpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.repository.StudentRepository;
import com.iet.onlineExaminationSystem.service.auth.LoginService;

import jakarta.servlet.http.HttpSession;

@Service
public class LoginServiceImpl implements LoginService{

	@Autowired
    private StudentRepository studentRepository;
	


    @Value("${admin.username}")
    private String adminUsername;

    @Value("${admin.password}")
    private String adminPassword;

    @Override
    public boolean authenticateAdmin(String email, String password, HttpSession session) {
        if (adminUsername.equals(email) && adminPassword.equals(password)) {
            session.setAttribute("role", "admin");
            session.setAttribute("email", "admin");
            return true;
        }
        return false;
    }

    @Override
    public Student authenticateStudent(String email, String password, HttpSession session) {
        Student student = studentRepository.findByEmail(email);
        if (student != null && student.getPassword().equals(password)) {
            session.setAttribute("role", "user");
            session.setAttribute("student", student);
            return student;
        }
        return null;
    }

    @Override
    public void logout(HttpSession session) {
        session.invalidate();
    }
}
