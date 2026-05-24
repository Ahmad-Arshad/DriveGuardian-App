package com.driveguardian.backend.service;

import com.driveguardian.backend.dto.AlertResponse;
import com.driveguardian.backend.entity.AppAlert;
import com.driveguardian.backend.entity.User;
import com.driveguardian.backend.enums.Role;
import com.driveguardian.backend.repository.AppAlertRepository;
import com.driveguardian.backend.repository.UserRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AlertService {

    private final AppAlertRepository alertRepository;
    private final UserRepository userRepository;

    public AlertService(AppAlertRepository alertRepository, UserRepository userRepository) {
        this.alertRepository = alertRepository;
        this.userRepository = userRepository;
    }

    public List<AlertResponse> getAllAlerts() {
        return alertRepository.findAll()
                .stream()
                .filter(a -> a.getUser() != null && a.getUser().getRole() == Role.USER)
                .map(this::mapToResponse)
                .toList();
    }

    public List<AlertResponse> getAlertsByUser(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        if (user.getRole() == Role.ADMIN) {
            return List.of();
        }

        return alertRepository.findByUser(user)
                .stream()
                .map(this::mapToResponse)
                .toList();
    }

    private AlertResponse mapToResponse(AppAlert alert) {
        return new AlertResponse(
                alert.getId(),
                alert.getViolationType().name(),
                alert.getStatus().name(),
                alert.getDate(),
                alert.getTime(),
                alert.getLocation(),
                alert.getSnapshotUrl(),
                alert.getMessage(),
                alert.getUser() != null ? alert.getUser().getId() : null,
                alert.getUser() != null ? alert.getUser().getFullName() : null
        );
    }
}