package com.iet.onlineExaminationSystem.service.adminimpl;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.*;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.iet.onlineExaminationSystem.entity.*;
import com.iet.onlineExaminationSystem.repository.ExamsResultRepository;
import com.iet.onlineExaminationSystem.service.admin.AdminResultService;

@Service
public class AdminResultServiceImpl implements AdminResultService {

	@Autowired
    private ExamsResultRepository resultRepository;

    @Override
    public List<Result> getFilteredResults(String studentName, Long yearId, Long departmentId,
                                           String examName, String dateFrom, String dateTo) {

        List<Result> results = resultRepository.findAll();

        List<Result> filtered = results.stream().filter(r -> {

            if (studentName != null && !studentName.trim().isEmpty()) {
                String search = studentName.toLowerCase();
                if (!r.getStudent().getName().toLowerCase().contains(search)) {
                    return false;
                }
            }

            if (yearId != null && !r.getExam().getYear().getId().equals(yearId)) {
                return false;
            }

            if (departmentId != null && !r.getExam().getDepartment().getId().equals(departmentId)) {
                return false;
            }

            if (examName != null && !examName.trim().isEmpty()) {
                String searchExam = examName.toLowerCase();
                if (!r.getExam().getExamName().toLowerCase().contains(searchExam)) {
                    return false;
                }
            }

            if (dateFrom != null && !dateFrom.isEmpty()) {
                LocalDateTime fromDT = LocalDate.parse(dateFrom).atStartOfDay();
                if (r.getSubmittedAt().isBefore(fromDT)) return false;
            }

            if (dateTo != null && !dateTo.isEmpty()) {
                LocalDateTime toDT = LocalDate.parse(dateTo).atTime(LocalTime.MAX);
                if (r.getSubmittedAt().isAfter(toDT)) return false;
            }

            return true;
        }).collect(Collectors.toList());

        filtered.forEach(r -> {
            if (r.getSubmittedAt() != null) {
                r.setConvertedDate(Timestamp.valueOf(r.getSubmittedAt()));
            }
        });

        return filtered;
    }
}

