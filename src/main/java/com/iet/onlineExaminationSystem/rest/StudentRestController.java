package com.iet.onlineExaminationSystem.rest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.entity.Student;
import com.iet.onlineExaminationSystem.repository.StudentRepository;

import java.util.List;

@RestController
@RequestMapping("/api/student")
@CrossOrigin(origins = "*")
public class StudentRestController {

    @Autowired
    private StudentRepository studentRepository;

    // ✅ Get all students
    @GetMapping
    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

   
    @PostMapping("/add")
    public Student createStudent(@RequestBody Student student) {
        return studentRepository.save(student);
    }
    @PostMapping("/addall")
    public List<Student> createQuestionsBulk(@RequestBody List<Student> students) {
        return studentRepository.saveAll(students);
    }
    

    // ✅ Delete student
    @DeleteMapping("/{id}")
    public void deleteStudent(@PathVariable Long id) {
        studentRepository.deleteById(id);
    }
    @DeleteMapping("/all")
    public void deleteAllStudents() {
        studentRepository.deleteAll();
    }
}

