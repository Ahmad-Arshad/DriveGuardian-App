package com.driveguardian.backend.repository;

import com.driveguardian.backend.entity.AppAlert;
import com.driveguardian.backend.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface AppAlertRepository extends JpaRepository<AppAlert, Long> {
    List<AppAlert> findByUser(User user);
}