package com.driveguardian.backend.controller;

import com.driveguardian.backend.dto.ViolationResponse;
import com.driveguardian.backend.service.ViolationService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/violations")
@CrossOrigin(origins = "*")
public class ViolationController {

    private final ViolationService violationService;

    public ViolationController(ViolationService violationService) {
        this.violationService = violationService;
    }

    @GetMapping
    public ResponseEntity<List<ViolationResponse>> getAllViolations() {
        return ResponseEntity.ok(violationService.getAllViolations());
    }

    @GetMapping("/{id}")
    public ResponseEntity<ViolationResponse> getViolationById(@PathVariable Long id) {
        return ResponseEntity.ok(violationService.getViolationById(id));
    }

    @GetMapping("/user/{userId}")
    public ResponseEntity<List<ViolationResponse>> getViolationsByUser(@PathVariable Long userId) {
        return ResponseEntity.ok(violationService.getViolationsByUser(userId));
    }

    @PutMapping("/{id}/approve")
    public ResponseEntity<ViolationResponse> approveViolation(@PathVariable Long id) {
        return ResponseEntity.ok(violationService.approveViolation(id));
    }

    @PutMapping("/{id}/mark-wrong")
    public ResponseEntity<ViolationResponse> markWrong(@PathVariable Long id) {
        return ResponseEntity.ok(violationService.markWrong(id));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteViolation(@PathVariable Long id) {
        return ResponseEntity.ok(violationService.deleteViolation(id));
    }
}