package com.iet.onlineExaminationSystem.controller.auth;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.service.auth.LoginService;

import jakarta.servlet.http.HttpSession;

@Controller
public class LoginController {

	@Autowired
	private LoginService authService;

	@GetMapping("/login")
	public String showLoginPage() {
		return "auth/login";
	}

	@PostMapping("/login")
	public String login(@RequestParam String email, @RequestParam String password, @RequestParam String role,
			Model model, HttpSession session) {

		if ("admin".equalsIgnoreCase(role)) {
			if (authService.authenticateAdmin(email, password, session)) {
				return "redirect:/admin/dashboard";
			} else {
				model.addAttribute("error", "Invalid Admin credentials");
				return "auth/login";
			}
		} else if ("user".equalsIgnoreCase(role)) {
			Student student = authService.authenticateStudent(email, password, session);
			if (student != null) {
				return "redirect:/user/dashboard";
			} else {
				model.addAttribute("error", "Invalid Email or Password");
				return "auth/login";
			}
		}

		model.addAttribute("error", "Please select a valid role");
		return "auth/login";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		authService.logout(session);
		return "redirect:/login";
	}
}
