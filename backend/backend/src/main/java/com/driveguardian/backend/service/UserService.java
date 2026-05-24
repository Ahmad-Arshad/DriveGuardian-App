package com.driveguardian.backend.service;

import com.driveguardian.backend.dto.UserResponse;
import com.driveguardian.backend.entity.User;
import com.driveguardian.backend.enums.Role;
import com.driveguardian.backend.enums.UserStatus;
import com.driveguardian.backend.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.List;



@Service
public class UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    

    public UserService(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    public List<UserResponse> getAllUsers() {
        return userRepository.findByRole(Role.USER)
                .stream()
                .map(this::mapToResponse)
                .toList();
    }

    public UserResponse updateUserStatus(Long userId, String status) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        if (user.getRole() == Role.ADMIN) {
            throw new RuntimeException("Admin users cannot be updated from driver list.");
        }

        try {
            user.setStatus(UserStatus.valueOf(status.toUpperCase()));
        } catch (Exception e) {
            throw new RuntimeException("Invalid status. Use ACTIVE or INACTIVE");
        }

        User updated = userRepository.save(user);
        return mapToResponse(updated);
    }

    private UserResponse mapToResponse(User user) {
        return new UserResponse(
                user.getId(),
                user.getFullName(),
                user.getEmail(),
                user.getPhone(),
                user.getRole().name(),
                user.getStatus().name(),
                user.getSafetyScore()
        );
    }

    public UserResponse updateProfile(Long userId, com.driveguardian.backend.dto.UpdateProfileRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
    
        user.setFullName(request.getFullName());
        user.setPhone(request.getPhone());
    
        User updated = userRepository.save(user);
        return mapToResponse(updated);
    }

    public String changePassword(Long userId, com.driveguardian.backend.dto.ChangePasswordRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
    
        if (!passwordEncoder.matches(request.getCurrentPassword(), user.getPassword())) {
            throw new RuntimeException("Current password is incorrect.");
        }
    
        if (request.getNewPassword().trim().length() < 4) {
            throw new RuntimeException("New password must be at least 4 characters.");
        }
    
        if (passwordEncoder.matches(request.getNewPassword(), user.getPassword())) {
            throw new RuntimeException("New password must be different from current password.");
        }
    
        user.setPassword(passwordEncoder.encode(request.getNewPassword()));
        userRepository.save(user);
    
        return "Password changed successfully.";
    }
}