package com.jobportal.jobportal.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.jobportal.jobportal.entity.Application;

public interface ApplicationRepository extends JpaRepository<Application, Long> {
}