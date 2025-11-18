package com.iet.onlineExaminationSystem.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.repository.*;
import com.iet.onlineExaminationSystem.service.admin.AdminStudentService;

@Controller
@RequestMapping("/admin")
public class AdminStudentController {

	@Autowired
	private AdminStudentService studentService;
	@Autowired
	private YearRepository yearRepository;
	@Autowired
	private DepartmentRepository departmentRepository;

	@GetMapping("/students")
	public String studentsPage(Model model) {
		model.addAttribute("students", studentService.getAllStudents());
		model.addAttribute("departments", departmentRepository.findAll());
		model.addAttribute("years", yearRepository.findAll());
		return "admin/students";
	}

	@PostMapping("/student/add")
	public String addStudent(@RequestParam String name, @RequestParam String email, @RequestParam String password,
			@RequestParam Long yearId, @RequestParam Long departmentId) {

		studentService.addStudent(name, email, password, yearId, departmentId);
		return "redirect:/admin/students?success=add";
	}

	@PostMapping("/student/edit")
	public String editStudent(@RequestParam Long id, @RequestParam String name, @RequestParam String email,
			@RequestParam(required = false) String password, @RequestParam Long yearId,
			@RequestParam Long departmentId) {

		studentService.editStudent(id, name, email, password, yearId, departmentId);
		return "redirect:/admin/students?success=edit";
	}

	@GetMapping("/student/delete/{id}")
	public String deleteStudent(@PathVariable Long id) {
		studentService.deleteStudent(id);
		return "redirect:/admin/students?success=delete";
	}
}
