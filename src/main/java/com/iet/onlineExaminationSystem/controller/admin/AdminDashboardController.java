package com.iet.onlineExaminationSystem.controller.admin;


import java.util.*;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.iet.onlineExaminationSystem.service.admin.AdminDashboardService;

@Controller
@RequestMapping("/admin")
public class AdminDashboardController {
	
	@Autowired 
	private AdminDashboardService dashboardService;

    

	@GetMapping("/dashboard")
	public String dashboard(Model model) {

	    // Basic info
	    model.addAttribute("students", dashboardService.getAllStudents());
	    model.addAttribute("departments", dashboardService.getAllDepartments());
	    model.addAttribute("years", dashboardService.getAllYears());
	    model.addAttribute("questions", dashboardService.getAllQuestions());
	    model.addAttribute("exams", dashboardService.getAllExams());
	    model.addAttribute("upcomingExams", dashboardService.getUpcomingExams());

	    // Department strength
	    Map<String, Integer> deptStrength = dashboardService.getDepartmentStrength();
	    model.addAttribute("deptLabels", new ArrayList<>(deptStrength.keySet()));
	    model.addAttribute("deptCounts", new ArrayList<>(deptStrength.values()));

	    // System analytics from service
	    Map<String, List<Integer>> analytics = dashboardService.getAnalyticsData();
	    model.addAttribute("analyticsLabels", analytics.get("labels"));
	    model.addAttribute("analyticsExams", analytics.get("exams"));
	    
	    model.addAttribute("analyticsStudents", analytics.get("students"));
	    model.addAttribute("analyticsQuestions", analytics.get("questions"));

	    // System stats
	    Map<String, Object> systemStats = dashboardService.getSystemStats();
	    model.addAllAttributes(systemStats);

	    return "admin/admin-dashboard";
	}
}
