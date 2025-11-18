package com.iet.onlineExaminationSystem.service.admin;

import java.util.List;

import com.iet.onlineExaminationSystem.entity.Year;

public interface AdminYearService {
	List<Year> getAllYears();
	void addYear(String yearName);
	void editYear(Long id,String newYearName);
	void deleteYear(Long id);
	
}
