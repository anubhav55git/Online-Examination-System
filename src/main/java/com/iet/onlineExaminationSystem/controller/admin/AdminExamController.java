package com.iet.onlineExaminationSystem.controller.admin;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.repository.DepartmentRepository;
import com.iet.onlineExaminationSystem.repository.QuestionRepository;
import com.iet.onlineExaminationSystem.repository.YearRepository;
import com.iet.onlineExaminationSystem.service.admin.AdminExamService;

@Controller
@RequestMapping("/admin")
public class AdminExamController {

    @Autowired private AdminExamService examService;
    @Autowired private DepartmentRepository departmentRepository;
    @Autowired private YearRepository yearRepository;
    @Autowired private QuestionRepository questionRepository;

    @GetMapping("/exams")
    public String showExams(Model model) {
        model.addAttribute("exams", examService.getAllExams());
        model.addAttribute("departments", departmentRepository.findAll());
        model.addAttribute("years", yearRepository.findAll());
        model.addAttribute("questions", questionRepository.findAll());
        return "admin/exams";
    }

    @PostMapping("/exam/add")
    public String addExam(@RequestParam String examName,
                          @RequestParam String examDate,
                          @RequestParam String startTime,
                          @RequestParam int duration,
                          @RequestParam int totalMarks,
                          @RequestParam Long yearId,
                          @RequestParam Long departmentId) {

        examService.addExam(examName, examDate, startTime, duration, totalMarks, yearId, departmentId);
        return "redirect:/admin/exams?success=added";
    }

    @PostMapping("/exam/edit")
    public String editExam(@RequestParam Long id,
                           @RequestParam String examName,
                           @RequestParam String examDate,
                           @RequestParam String startTime,
                           @RequestParam int duration,
                           @RequestParam int totalMarks,
                           @RequestParam Long yearId,
                           @RequestParam Long departmentId) {

        examService.editExam(id, examName, examDate, startTime, duration, totalMarks, yearId, departmentId);
        return "redirect:/admin/exams?success=updated";
    }

    @GetMapping("/exam/delete/{id}")
    public String deleteExam(@PathVariable Long id) {
        examService.deleteExam(id);
        return "redirect:/admin/exams?success=deleted";
    }

    @GetMapping("/exam/{examId}/questions")
    public String viewExamQuestions(@PathVariable Long examId, Model model) {
        model.addAttribute("exam", examService.getExamById(examId));
        model.addAttribute("assignedQuestions", examService.getQuestionsForExam(examId));
        model.addAttribute("allQuestions", examService.getAvailableQuestionsForExam(examId));
        return "admin/exam-questions";
    }

    @PostMapping("/exam/{examId}/add-questions")
    public String addQuestionsToExam(@PathVariable Long examId,
                                     @RequestParam(required = false) List<Long> questionIds) {
        examService.addQuestionsToExam(examId, questionIds);
        return "redirect:/admin/exam/" + examId + "/questions?success=added";
    }

    @GetMapping("/exam/{examId}/remove-question/{questionId}")
    public String removeQuestionFromExam(@PathVariable Long examId, @PathVariable Long questionId) {
        examService.removeQuestionFromExam(examId, questionId);
        return "redirect:/admin/exam/" + examId + "/questions?success=removed";
    }

    @PostMapping("/exam/question/edit")
    public String editQuestion(@RequestParam Long questionId,
                               @RequestParam String questionText,
                               @RequestParam Long examId) {
        examService.editQuestion(questionId, questionText);
        return "redirect:/admin/exam/" + examId + "/questions?success=edited";
    }
}
