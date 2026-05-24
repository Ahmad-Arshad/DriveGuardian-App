package com.driveguardian.backend.service;

import com.driveguardian.backend.dto.TripResponse;
import com.driveguardian.backend.entity.Trip;
import com.driveguardian.backend.entity.User;
import com.driveguardian.backend.repository.TripRepository;
import com.driveguardian.backend.repository.UserRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TripService {

    private final TripRepository tripRepository;
    private final UserRepository userRepository;

    public TripService(TripRepository tripRepository, UserRepository userRepository) {
        this.tripRepository = tripRepository;
        this.userRepository = userRepository;
    }

    public List<TripResponse> getAllTrips() {
        return tripRepository.findAll()
                .stream()
                .map(this::mapToResponse)
                .toList();
    }

    public List<TripResponse> getTripsByUser(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        return tripRepository.findByUser(user)
                .stream()
                .map(this::mapToResponse)
                .toList();
    }

    public TripResponse getTripById(Long id) {
        Trip trip = tripRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Trip not found"));

        return mapToResponse(trip);
    }

    private TripResponse mapToResponse(Trip trip) {
        return new TripResponse(
                trip.getId(),
                trip.getDate(),
                trip.getStartTime(),
                trip.getEndTime(),
                trip.getDuration(),
                trip.getStartLocation(),
                trip.getEndLocation(),
                trip.getTotalViolations(),
                trip.getTotalAlerts(),
                trip.getSafetyScore(),
                trip.getActive(),
                trip.getUser() != null ? trip.getUser().getId() : null,
                trip.getUser() != null ? trip.getUser().getFullName() : null
        );
    }
}