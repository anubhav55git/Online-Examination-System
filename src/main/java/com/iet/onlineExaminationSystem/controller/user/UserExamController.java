package com.iet.onlineExaminationSystem.controller.user;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.iet.onlineExaminationSystem.entity.Exam;
import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.service.user.UserExamService;

import java.time.LocalDateTime;
import java.util.List;

@Controller
@RequestMapping("/user")
public class UserExamController {

	@Autowired
	private UserExamService userExamService;

	// Show available exams
	@GetMapping("/exams")
	public String viewAvailableExams(HttpSession session, Model model) {
		Student student = (Student) session.getAttribute("student");
		if (student == null)
			return "redirect:/login";

		List<Exam> exams = userExamService.getAvailableExamsForStudent(student);
		model.addAttribute("student", student);
		model.addAttribute("exams", exams);
		model.addAttribute("currentTime", LocalDateTime.now());

		return "user/user-exams";
	}

	// Begin exam (POST)
	@PostMapping("/exam/{id}/begin")
    public String beginExam(@PathVariable Long id, HttpSession session, RedirectAttributes redirectAttributes) {
        Student student = (Student) session.getAttribute("student");
        if (student == null) return "redirect:/login";

        boolean canStart = userExamService.beginExam(id, student, session);
        if (!canStart) {
            redirectAttributes.addFlashAttribute("error", "You cannot start this exam right now.");
            return "redirect:/user/exams";
        }

        return "redirect:/user/exam/" + id + "/questions";
    }

    @GetMapping("/exam/{id}/questions")
    public String loadQuestions(@PathVariable Long id, HttpSession session, Model model) {
        Exam exam = (Exam) session.getAttribute("currentExam");
        if (exam == null || !exam.getId().equals(id)) {
            return "redirect:/user/exams";
        }
        model.addAttribute("exam", exam);
        model.addAttribute("questions", exam.getQuestions());
        return "user/user-exam-start";
    }
	// Submit exam
	@PostMapping("/exam/{id}/submit")
	public String submitExam(@PathVariable Long id, HttpSession session, HttpServletRequest request) {

		Student student = (Student) session.getAttribute("student");
		if (student == null)
			return "redirect:/login";

		boolean ok = userExamService.submitExam(id, student, request, session);
		if (!ok) {
			return "redirect:/user/exams";
		}

		return "redirect:/user/results?showLatest=true&t=" + System.currentTimeMillis();
	}
	
	
}
