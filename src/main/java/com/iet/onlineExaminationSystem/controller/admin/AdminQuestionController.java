package com.iet.onlineExaminationSystem.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.entity.*;
import com.iet.onlineExaminationSystem.repository.*;

@Controller
@RequestMapping("/admin")
public class AdminQuestionController {

	@Autowired
	private QuestionRepository questionRepository;
	@Autowired
	private DepartmentRepository departmentRepository;
	@Autowired
	private YearRepository yearRepository;

	@GetMapping("/questions")
	public String questionsPage(Model model) {
		model.addAttribute("questions", questionRepository.findAll());
		model.addAttribute("departments", departmentRepository.findAll());
		model.addAttribute("years", yearRepository.findAll());
		return "admin/questions";
	}

	@PostMapping("/question/add")
	public String addQuestion(@RequestParam String questionText, @RequestParam String optionA,
			@RequestParam String optionB, @RequestParam String optionC, @RequestParam String optionD,
			@RequestParam String correctAnswer, @RequestParam Long yearId, @RequestParam Long departmentId) {
		yearRepository.findById(yearId)
				.ifPresent(y -> departmentRepository.findById(departmentId).ifPresent(d -> questionRepository
						.save(new Question(questionText, optionA, optionB, optionC, optionD, correctAnswer, y, d))));
		return "redirect:/admin/questions";
	}

	@PostMapping("/question/edit")
	public String editQuestion(@RequestParam Long id, @RequestParam String questionText, @RequestParam String optionA,
			@RequestParam String optionB, @RequestParam String optionC, @RequestParam String optionD,
			@RequestParam String correctAnswer, @RequestParam Long yearId, @RequestParam Long departmentId) {
		questionRepository.findById(id).ifPresent(q -> {
			q.setQuestionText(questionText);
			q.setOptionA(optionA);
			q.setOptionB(optionB);
			q.setOptionC(optionC);
			q.setOptionD(optionD);
			q.setCorrectAnswer(correctAnswer);
			yearRepository.findById(yearId).ifPresent(q::setYear);
			departmentRepository.findById(departmentId).ifPresent(q::setDepartment);
			questionRepository.save(q);
		});
		return "redirect:/admin/questions";
	}

	@GetMapping("/question/delete/{id}")
	public String deleteQuestion(@PathVariable Long id) {
		questionRepository.deleteById(id);
		return "redirect:/admin/questions";
	}
}
