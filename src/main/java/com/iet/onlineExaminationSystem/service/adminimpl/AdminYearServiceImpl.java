package com.iet.onlineExaminationSystem.service.adminimpl;



import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.Year;
import com.iet.onlineExaminationSystem.repository.YearRepository;
import com.iet.onlineExaminationSystem.service.admin.AdminYearService;

@Service
public class AdminYearServiceImpl implements AdminYearService {

	@Autowired
	YearRepository yearRepository;
	@Override
	public List<Year> getAllYears() {
		
		return yearRepository.findAll();
	}

	@Override
	public void addYear(String yearName) {
	Year year=new Year(yearName);
	yearRepository.save(year);
		
	}

	@Override
	public void editYear(Long id, String newYearName) {
		yearRepository.findById(id).ifPresent(year ->{year.setYearName(newYearName);
		  yearRepository.save(year);
	});
		
		
	}

	@Override
	public void deleteYear(Long id) {
		yearRepository.deleteById(id);
		
	}


	
}

