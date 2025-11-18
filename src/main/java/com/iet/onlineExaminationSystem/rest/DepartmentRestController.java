package com.iet.onlineExaminationSystem.rest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.entity.Department;
import com.iet.onlineExaminationSystem.repository.DepartmentRepository;

import java.util.List;

@RestController
@RequestMapping("/api/department")
@CrossOrigin(origins = "*")
public class DepartmentRestController {

	@Autowired
	private DepartmentRepository departmentRepository;

	@GetMapping
	public List<Department> getAllDepartments() {
		return departmentRepository.findAll();
	}

	@PostMapping("/add")
	public Department createDepartment(@RequestBody Department department) {
		return departmentRepository.save(department);
	}
	
	@PostMapping("/addall")
    public List<Department> createDepartmentsBulk(@RequestBody List<Department> departments) {
        return departmentRepository.saveAll(departments);
    }

	// ✅ Delete department
	@DeleteMapping("/{id}")
	public void deleteDepartment(@PathVariable Long id) {
		departmentRepository.deleteById(id);
	}
	 @DeleteMapping("/all")
	    public void deleteAllDepartments() {
	        departmentRepository.deleteAll();
	    }
}
