package com.iet.onlineExaminationSystem.rest;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.iet.onlineExaminationSystem.entity.Year;
import com.iet.onlineExaminationSystem.repository.YearRepository;

@RestController
	@RequestMapping("/api/year")
	@CrossOrigin(origins = "*")
	public class YearRestController {

	    @Autowired
	    private YearRepository yearRepository;

	   
	    @GetMapping
	    public List<Year> getAllYears() {
	        return yearRepository.findAll();
	    }

	    
	    @PostMapping("/add")
	    public Year createYear(@RequestBody Year year) {
	        return yearRepository.save(year);
	    }

	    @PostMapping("/addall")
	    public List<Year> createYearsBulk(@RequestBody List<Year> years) {
	        return yearRepository.saveAll(years);
	    }

	   
	    @DeleteMapping("/{id}")
	    public void deleteYear(@PathVariable Long id) {
	        yearRepository.deleteById(id);
	    }
	    @DeleteMapping("/all")
	    public String deleteAllYears() {
	        yearRepository.deleteAll();
	        return "done";
	    }
	}

