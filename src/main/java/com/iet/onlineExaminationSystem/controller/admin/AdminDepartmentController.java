package com.iet.onlineExaminationSystem.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.service.admin.AdminDepartmentService;

@Controller
@RequestMapping("/admin")
public class AdminDepartmentController {

	 @Autowired
	    private AdminDepartmentService departmentService;

	    @GetMapping("/departments")
	    public String departmentsPage(Model model) {
	        model.addAttribute("departments", departmentService.getAllDepartments());
	        return "admin/departments";
	    }

	    @PostMapping("/department/add")
	    public String addDepartment(@RequestParam String name) {
	        departmentService.addDepartment(name);
	        return "redirect:/admin/departments";
	    }

	    @PostMapping("/department/edit")
	    public String editDepartment(@RequestParam Long id, @RequestParam String name) {
	        departmentService.editDepartment(id, name);
	        return "redirect:/admin/departments";
	    }

	    @GetMapping("/department/delete/{id}")
	    public String deleteDepartment(@PathVariable Long id) {
	        departmentService.deleteDepartment(id);
	        return "redirect:/admin/departments";
	    }
}
