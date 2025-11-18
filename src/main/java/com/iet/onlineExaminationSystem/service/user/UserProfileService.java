package com.iet.onlineExaminationSystem.service.user;

import com.iet.onlineExaminationSystem.entity.Student;



public interface UserProfileService {
	
	Student getStudentById(Long id);

    boolean isAuthorized(Long sessionStudentId, Long operationStudentId);

    void updateProfile(Long id, String name, String email);

    void changePassword(Long id, String currentPassword, String newPassword) throws Exception;
}
