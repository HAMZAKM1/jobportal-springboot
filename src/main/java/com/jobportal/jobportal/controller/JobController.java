package com.jobportal.jobportal.controller;

import org.springframework.web.bind.annotation.*;
import java.util.List;

import com.jobportal.jobportal.entity.Job;
import com.jobportal.jobportal.repository.JobRepository;

@RestController
@RequestMapping("/jobs")
public class JobController {

    private final JobRepository repo;

    public JobController(JobRepository repo) {
        this.repo = repo;
    }

    @GetMapping
    public List<Job> getJobs() {
        return repo.findAll();
    }

    @PostMapping
    public Job createJob(@RequestBody Job job) {
        return repo.save(job);
    }
    // 🔹 Get Job by ID
    @GetMapping("/{id}")
    public Job getJob(@PathVariable Long id) {
    return repo.findById(id).orElse(null);
   }

// 🔹 Apply Job API
    @PostMapping("/apply")
    public String applyJob() {
    return "Applied successfully!";
    }
}