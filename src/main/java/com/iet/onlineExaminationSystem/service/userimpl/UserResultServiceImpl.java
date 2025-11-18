package com.iet.onlineExaminationSystem.service.userimpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.Result;
import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.repository.ResultRepository;
import com.iet.onlineExaminationSystem.service.user.UserResultService;



@Service
public class UserResultServiceImpl implements UserResultService{
	@Autowired
    private ResultRepository resultRepository;

    @Override
    public List<Result> getResultsForStudent(Student student) {
        return resultRepository.findByStudentOrderBySubmittedAtDesc(student);
    }

    @Override
    public Result getResultByIdAndStudent(Long id, Student student) {
        return resultRepository.findById(id)
                .filter(result -> result.getStudent().getId().equals(student.getId()))
                .orElse(null);
    }
}
