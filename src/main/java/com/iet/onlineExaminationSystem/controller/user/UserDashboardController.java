package com.iet.onlineExaminationSystem.controller.user;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.service.user.UserDashboardService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserDashboardController {

	@Autowired
    private UserDashboardService dashboardService;

    @GetMapping("/dashboard")
    public String studentHome(HttpSession session, Model model) {

        if (!dashboardService.isLoggedIn(session)) {
            return "redirect:/login";
        }

        Student student = dashboardService.getLoggedInStudent(session);
        model.addAttribute("student", student);

        return "user/user-dashboard"; // View JSP
    }
}
