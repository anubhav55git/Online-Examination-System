package com.iet.onlineExaminationSystem.rest;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.iet.onlineExaminationSystem.entity.Question;
import com.iet.onlineExaminationSystem.repository.QuestionRepository;

import java.util.List;

@RestController
@RequestMapping("/api/question")
@CrossOrigin(origins = "*")
public class QuestionRestController {

    @Autowired
    private QuestionRepository questionRepository;

    
    @GetMapping
    public List<Question> getAllQuestions() {
        return questionRepository.findAll();
    }
    

   
    @PostMapping("/add")
    public Question createQuestion(@RequestBody Question question) {
        return questionRepository.save(question);
    }

    @PostMapping("/addall")
    public List<Question> createQuestionsBulk(@RequestBody List<Question> questions) {
        return questionRepository.saveAll(questions);
    }

   
    @DeleteMapping("/all")
    public void deleteAllQuestions() {
        questionRepository.deleteAll();
    }
}

