package com.driveguardian.backend.repository;

import com.driveguardian.backend.entity.User;
import com.driveguardian.backend.entity.Violation;
import com.driveguardian.backend.enums.ViolationStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ViolationRepository extends JpaRepository<Violation, Long> {
    List<Violation> findByUser(User user);
    List<Violation> findByStatus(ViolationStatus status);
}