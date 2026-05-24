package com.driveguardian.backend.service;

import com.driveguardian.backend.dto.ViolationResponse;
import com.driveguardian.backend.entity.User;
import com.driveguardian.backend.entity.Violation;
import com.driveguardian.backend.enums.Role;
import com.driveguardian.backend.enums.ViolationStatus;
import com.driveguardian.backend.repository.UserRepository;
import com.driveguardian.backend.repository.ViolationRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ViolationService {

    private final ViolationRepository violationRepository;
    private final UserRepository userRepository;

    public ViolationService(ViolationRepository violationRepository, UserRepository userRepository) {
        this.violationRepository = violationRepository;
        this.userRepository = userRepository;
    }

    public List<ViolationResponse> getAllViolations() {
        return violationRepository.findAll()
                .stream()
                .filter(v -> v.getUser() != null && v.getUser().getRole() == Role.USER)
                .map(this::mapToResponse)
                .toList();
    }

    public List<ViolationResponse> getViolationsByUser(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        if (user.getRole() == Role.ADMIN) {
            return List.of();
        }

        return violationRepository.findByUser(user)
                .stream()
                .map(this::mapToResponse)
                .toList();
    }

    public ViolationResponse getViolationById(Long id) {
        Violation violation = violationRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Violation not found"));

        if (violation.getUser() != null && violation.getUser().getRole() == Role.ADMIN) {
            throw new RuntimeException("Admin violations are not accessible.");
        }

        return mapToResponse(violation);
    }

    public ViolationResponse approveViolation(Long id) {
        Violation violation = violationRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Violation not found"));

        violation.setStatus(ViolationStatus.REVIEWED);
        Violation updated = violationRepository.save(violation);

        return mapToResponse(updated);
    }

    public ViolationResponse markWrong(Long id) {
        Violation violation = violationRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Violation not found"));

        violation.setStatus(ViolationStatus.MARKED_WRONG);
        Violation updated = violationRepository.save(violation);

        return mapToResponse(updated);
    }

    public String deleteViolation(Long id) {
        Violation violation = violationRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Violation not found"));

        violationRepository.delete(violation);
        return "Violation deleted successfully";
    }

    private ViolationResponse mapToResponse(Violation violation) {
        return new ViolationResponse(
                violation.getId(),
                violation.getType().name(),
                violation.getStatus().name(),
                violation.getDate(),
                violation.getTime(),
                violation.getLocation(),
                violation.getSnapshotUrl(),
                violation.getConfidence(),
                violation.getNotes(),
                violation.getAlertGenerated(),
                violation.getUser() != null ? violation.getUser().getId() : null,
                violation.getUser() != null ? violation.getUser().getFullName() : null
        );
    }
}