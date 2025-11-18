package com.iet.onlineExaminationSystem.service.user;

import java.util.List;

import com.iet.onlineExaminationSystem.entity.Result;
import com.iet.onlineExaminationSystem.entity.Student;



public interface UserResultService {
	
	 List<Result> getResultsForStudent(Student student);

	    Result getResultByIdAndStudent(Long id, Student student);
}
