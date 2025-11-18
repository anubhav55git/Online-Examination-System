package com.iet.onlineExaminationSystem.service.userimpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.repository.StudentRepository;
import com.iet.onlineExaminationSystem.service.user.UserProfileService;


@Service
public class UserProfileServiceImpl implements UserProfileService{
	@Autowired
    private StudentRepository studentRepository;

    @Override
    public Student getStudentById(Long id) {
        return studentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Student not found."));
    }

    @Override
    public boolean isAuthorized(Long sessionStudentId, Long operationStudentId) {
        return sessionStudentId != null && sessionStudentId.equals(operationStudentId);
    }

    @Override
    public void updateProfile(Long id, String name, String email) {
        Student student = getStudentById(id);
        student.setName(name.trim());
        student.setEmail(email.trim().toLowerCase());
        studentRepository.save(student);
    }

    @Override
    public void changePassword(Long id, String currentPassword, String newPassword) throws Exception {
        Student student = getStudentById(id);
        if (!student.getPassword().equals(currentPassword)) {
            throw new Exception("Current password is incorrect");
        }
        student.setPassword(newPassword.trim());
        studentRepository.save(student);
    }
}
