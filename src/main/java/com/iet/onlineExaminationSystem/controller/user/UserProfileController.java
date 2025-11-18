package com.iet.onlineExaminationSystem.controller.user;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.service.user.UserProfileService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserProfileController {

	@Autowired
	private UserProfileService profileService;

	@GetMapping("/profile")
	public String showProfile(HttpSession session, Model model) {
		Student sessionStudent = (Student) session.getAttribute("student");
		if (sessionStudent == null)
			return "redirect:/login";

		Student student = profileService.getStudentById(sessionStudent.getId());
		model.addAttribute("student", student);

		return "user/user-profile";
	}

	@PostMapping("/profile/update")
	public String updateProfile(@RequestParam Long id, @RequestParam String name, @RequestParam String email,
			HttpSession session, Model model) {

		Student sessionStudent = (Student) session.getAttribute("student");
		if (!profileService.isAuthorized(sessionStudent.getId(), id))
			return "redirect:/login";

		profileService.updateProfile(id, name, email);

		session.setAttribute("student", profileService.getStudentById(id));
		model.addAttribute("successProfile", "Profile updated successfully!");
		return "redirect:/user/profile";
	}

	@PostMapping("/profile/change-password")
	public String changePassword(@RequestParam Long id, @RequestParam String currentPassword,
			@RequestParam String newPassword, @RequestParam String confirmPassword, HttpSession session, Model model) {

		Student sessionStudent = (Student) session.getAttribute("student");
		if (!profileService.isAuthorized(sessionStudent.getId(), id))
			return "redirect:/login";

		if (!newPassword.equals(confirmPassword)) {
			model.addAttribute("errorPassword", "New passwords do not match.");
			return "redirect:/user/profile";
		}

		try {
			profileService.changePassword(id, currentPassword, newPassword);
			session.setAttribute("student", profileService.getStudentById(id));
			model.addAttribute("successPassword", "Password changed successfully!");
		} catch (Exception e) {
			model.addAttribute("errorPassword", e.getMessage());
		}

		return "redirect:/user/profile";
	}
}
