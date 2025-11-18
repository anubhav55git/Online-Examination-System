package com.iet.onlineExaminationSystem.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.service.admin.AdminYearService;

@Controller
@RequestMapping("/admin")
public class AdminYearController {

	@Autowired
    private AdminYearService yearService;

    @GetMapping("/years")
    public String yearsPage(Model model) {
        model.addAttribute("years", yearService.getAllYears());
        return "admin/years";
    }

    @PostMapping("/year/add")
    public String addYear(@RequestParam String yearName) {
        yearService.addYear(yearName);
        return "redirect:/admin/years";
    }

    @PostMapping("/year/edit")
    public String editYear(@RequestParam Long id, @RequestParam String yearName) {
        yearService.editYear(id, yearName);
        return "redirect:/admin/years";
    }

    @GetMapping("/year/delete/{id}")
    public String deleteYear(@PathVariable Long id) {
        yearService.deleteYear(id);
        return "redirect:/admin/years";
    }
}
