package com.iet.onlineExaminationSystem.controller.admin;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.repository.DepartmentRepository;
import com.iet.onlineExaminationSystem.repository.YearRepository;
import com.iet.onlineExaminationSystem.service.admin.AdminResultService;

@Controller
@RequestMapping("/admin")
public class AdminResultController {

	 @Autowired
	    private AdminResultService resultService;

	    @Autowired
	    private YearRepository yearRepository;

	    @Autowired
	    private DepartmentRepository departmentRepository;

	    @GetMapping("/results")
	    public String viewResults(@RequestParam(required = false) String studentName,
	                              @RequestParam(required = false) Long yearId,
	                              @RequestParam(required = false) Long departmentId,
	                              @RequestParam(required = false) String examName,
	                              @RequestParam(required = false) String dateFrom,
	                              @RequestParam(required = false) String dateTo,
	                              Model model) {

	        model.addAttribute("results", resultService.getFilteredResults(
	                studentName, yearId, departmentId, examName, dateFrom, dateTo));

	        model.addAttribute("years", yearRepository.findAll());
	        model.addAttribute("departments", departmentRepository.findAll());

	        model.addAttribute("studentName", studentName);
	        model.addAttribute("examName", examName);
	        model.addAttribute("yearId", yearId);
	        model.addAttribute("departmentId", departmentId);
	        model.addAttribute("dateFrom", dateFrom);
	        model.addAttribute("dateTo", dateTo);

	        return "admin/results";
	    }
}
