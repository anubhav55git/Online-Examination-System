package com.iet.onlineExaminationSystem.controller.user;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.entity.Result;
import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.service.user.UserResultService;

import java.util.List;

@Controller
@RequestMapping("/user")
public class UserResultController {

	 @Autowired
	    private UserResultService resultService;

	    @GetMapping("/results")
	    public String showResults(
	            @RequestParam(required = false) boolean showLatest,
	            HttpSession session,
	            Model model) {

	        Student student = (Student) session.getAttribute("student");
	        if (student == null) return "redirect:/login";

	        List<Result> results = resultService.getResultsForStudent(student);
	        model.addAttribute("results", results);

	        if (showLatest && !results.isEmpty()) {
	            model.addAttribute("latest", results.get(0));
	        }

	        return "user/user-results";
	    }

	    @GetMapping("/results/{id}")
	    public String viewSingleResult(
	            @PathVariable Long id,
	            HttpSession session,
	            Model model) {

	        Student student = (Student) session.getAttribute("student");
	        if (student == null) return "redirect:/login";

	        Result result = resultService.getResultByIdAndStudent(id, student);
	        if (result == null) {
	            return "redirect:/user/results";
	        }

	        model.addAttribute("result", result);
	        return "user/user-result";
	    }
}
