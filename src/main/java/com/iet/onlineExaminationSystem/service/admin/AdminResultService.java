package com.iet.onlineExaminationSystem.service.admin;

import java.util.List;

import com.iet.onlineExaminationSystem.entity.Result;

public interface AdminResultService {
	List<Result> getFilteredResults(String studentName, Long yearId, Long departmentId,
            String examName, String dateFrom, String dateTo);
}
