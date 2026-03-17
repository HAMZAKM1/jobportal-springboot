package com.jobportal.jobportal.controller;

import org.springframework.web.bind.annotation.*;
import java.util.List;

import com.jobportal.jobportal.entity.Application;
import com.jobportal.jobportal.repository.ApplicationRepository;

@RestController
@RequestMapping("/applications")
public class ApplicationController {

    private final ApplicationRepository repo;

    public ApplicationController(ApplicationRepository repo) {
        this.repo = repo;
    }

    @GetMapping
    public List<Application> getApplications() {
        return repo.findAll();
    }

    @PostMapping
    public Application apply(@RequestBody Application application) {
        application.setStatus("APPLIED");
        return repo.save(application);
    }
}