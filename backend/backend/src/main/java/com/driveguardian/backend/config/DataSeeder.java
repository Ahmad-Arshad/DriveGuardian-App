package com.driveguardian.backend.config;

import com.driveguardian.backend.entity.AppAlert;
import com.driveguardian.backend.entity.Trip;
import com.driveguardian.backend.entity.User;
import com.driveguardian.backend.entity.Violation;
import com.driveguardian.backend.enums.AlertStatus;
import com.driveguardian.backend.enums.ViolationStatus;
import com.driveguardian.backend.enums.ViolationType;
import com.driveguardian.backend.repository.AppAlertRepository;
import com.driveguardian.backend.repository.TripRepository;
import com.driveguardian.backend.repository.UserRepository;
import com.driveguardian.backend.repository.ViolationRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.Optional;

@Configuration
public class DataSeeder {

    @Bean
    CommandLineRunner seedData(
            UserRepository userRepository,
            TripRepository tripRepository,
            ViolationRepository violationRepository,
            AppAlertRepository appAlertRepository
    ) {
        return args -> {
            if (tripRepository.count() > 0 || violationRepository.count() > 0 || appAlertRepository.count() > 0) {
                return;
            }

            Optional<User> adminOpt = userRepository.findByEmail("admin@gmail.com");
            Optional<User> ahmadOpt = userRepository.findByEmail("ahmad@gmail.com");
            Optional<User> userOpt = userRepository.findByEmail("user@gmail.com");

            if (adminOpt.isEmpty() || ahmadOpt.isEmpty() || userOpt.isEmpty()) {
                System.out.println("Seed skipped: required users not found.");
                return;
            }

            User admin = adminOpt.get();
            User ahmad = ahmadOpt.get();
            User user = userOpt.get();

            Trip trip1 = new Trip();
            trip1.setDate("2026-04-08");
            trip1.setStartTime("09:10 AM");
            trip1.setEndTime("09:55 AM");
            trip1.setDuration("45 mins");
            trip1.setStartLocation("Model Town");
            trip1.setEndLocation("Johar Town");
            trip1.setTotalViolations(2);
            trip1.setTotalAlerts(2);
            trip1.setSafetyScore(78.0);
            trip1.setActive(false);
            trip1.setUser(ahmad);
            tripRepository.save(trip1);

            Trip trip2 = new Trip();
            trip2.setDate("2026-04-08");
            trip2.setStartTime("12:00 PM");
            trip2.setEndTime("12:40 PM");
            trip2.setDuration("40 mins");
            trip2.setStartLocation("Wapda Town");
            trip2.setEndLocation("Canal Road");
            trip2.setTotalViolations(1);
            trip2.setTotalAlerts(1);
            trip2.setSafetyScore(88.0);
            trip2.setActive(false);
            trip2.setUser(user);
            tripRepository.save(trip2);

            Trip trip3 = new Trip();
            trip3.setDate("2026-04-09");
            trip3.setStartTime("08:30 AM");
            trip3.setEndTime("--");
            trip3.setDuration("Active");
            trip3.setStartLocation("Township");
            trip3.setEndLocation("--");
            trip3.setTotalViolations(0);
            trip3.setTotalAlerts(0);
            trip3.setSafetyScore(100.0);
            trip3.setActive(true);
            trip3.setUser(ahmad);
            tripRepository.save(trip3);

            Violation violation1 = new Violation();
            violation1.setType(ViolationType.TEXTING);
            violation1.setStatus(ViolationStatus.DETECTED);
            violation1.setDate("2026-04-08");
            violation1.setTime("09:22 AM");
            violation1.setLocation("Model Town Link Road");
            violation1.setSnapshotUrl("snapshot_texting_1.jpg");
            violation1.setConfidence(92.5);
            violation1.setNotes("Phone use detected while driving.");
            violation1.setAlertGenerated(true);
            violation1.setUser(ahmad);
            violationRepository.save(violation1);

            Violation violation2 = new Violation();
            violation2.setType(ViolationType.SLEEPING);
            violation2.setStatus(ViolationStatus.UNDER_REVIEW);
            violation2.setDate("2026-04-08");
            violation2.setTime("09:41 AM");
            violation2.setLocation("Johar Town");
            violation2.setSnapshotUrl("snapshot_sleeping_1.jpg");
            violation2.setConfidence(95.0);
            violation2.setNotes("Possible eye closure detected.");
            violation2.setAlertGenerated(true);
            violation2.setUser(ahmad);
            violationRepository.save(violation2);

            Violation violation3 = new Violation();
            violation3.setType(ViolationType.CALLING);
            violation3.setStatus(ViolationStatus.REVIEWED);
            violation3.setDate("2026-04-08");
            violation3.setTime("12:15 PM");
            violation3.setLocation("Canal Road");
            violation3.setSnapshotUrl("snapshot_calling_1.jpg");
            violation3.setConfidence(89.0);
            violation3.setNotes("Calling posture detected.");
            violation3.setAlertGenerated(true);
            violation3.setUser(user);
            violationRepository.save(violation3);

            Violation violation4 = new Violation();
            violation4.setType(ViolationType.EATING);
            violation4.setStatus(ViolationStatus.DETECTED);
            violation4.setDate("2026-04-07");
            violation4.setTime("05:18 PM");
            violation4.setLocation("Ferozepur Road");
            violation4.setSnapshotUrl("snapshot_eating_1.jpg");
            violation4.setConfidence(83.0);
            violation4.setNotes("Eating detected during trip.");
            violation4.setAlertGenerated(false);
            violation4.setUser(ahmad);
            violationRepository.save(violation4);

            AppAlert alert1 = new AppAlert();
            alert1.setViolationType(ViolationType.TEXTING);
            alert1.setStatus(AlertStatus.NEW_ALERT);
            alert1.setDate("2026-04-08");
            alert1.setTime("09:22 AM");
            alert1.setLocation("Model Town Link Road");
            alert1.setSnapshotUrl("snapshot_texting_1.jpg");
            alert1.setMessage("Texting detected during active trip.");
            alert1.setUser(ahmad);
            appAlertRepository.save(alert1);

            AppAlert alert2 = new AppAlert();
            alert2.setViolationType(ViolationType.SLEEPING);
            alert2.setStatus(AlertStatus.ACKNOWLEDGED);
            alert2.setDate("2026-04-08");
            alert2.setTime("09:41 AM");
            alert2.setLocation("Johar Town");
            alert2.setSnapshotUrl("snapshot_sleeping_1.jpg");
            alert2.setMessage("Possible drowsiness detected.");
            alert2.setUser(ahmad);
            appAlertRepository.save(alert2);

            AppAlert alert3 = new AppAlert();
            alert3.setViolationType(ViolationType.CALLING);
            alert3.setStatus(AlertStatus.RESOLVED);
            alert3.setDate("2026-04-08");
            alert3.setTime("12:15 PM");
            alert3.setLocation("Canal Road");
            alert3.setSnapshotUrl("snapshot_calling_1.jpg");
            alert3.setMessage("Calling detected while driving.");
            alert3.setUser(user);
            appAlertRepository.save(alert3);

            AppAlert alert4 = new AppAlert();
            alert4.setViolationType(ViolationType.LOOKING_BACK);
            alert4.setStatus(AlertStatus.NEW_ALERT);
            alert4.setDate("2026-04-09");
            alert4.setTime("08:48 AM");
            alert4.setLocation("Township");
            alert4.setSnapshotUrl("snapshot_looking_back_1.jpg");
            alert4.setMessage("Looking back detected during active monitoring.");
            alert4.setUser(ahmad);
            appAlertRepository.save(alert4);

            System.out.println("Sample trips, violations, and alerts seeded successfully.");
        };
    }
}