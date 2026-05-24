import '../models/app_alert.dart';
import '../models/app_user.dart';
import '../models/trip.dart';
import '../models/violation.dart';

class MockData {
  static const AppUser currentUser = AppUser(
    id: 'u1',
    fullName: 'Ahmad Arshad',
    email: 'user@gmail.com',
    phone: '+92 300 1234567',
    role: UserRole.user,
    status: UserStatus.active,
    joinedDate: '2026-03-01',
    totalTrips: 12,
    totalViolations: 8,
    alertsToday: 2,
    safetyScore: 82,
  );

  static const AppUser currentAdmin = AppUser(
    id: 'a1',
    fullName: 'Admin User',
    email: 'admin@gmail.com',
    phone: '+92 311 7654321',
    role: UserRole.admin,
    status: UserStatus.active,
    joinedDate: '2026-01-10',
    totalTrips: 0,
    totalViolations: 0,
    alertsToday: 9,
    safetyScore: 100,
  );

  static const List<AppUser> users = [
    AppUser(
      id: 'u1',
      fullName: 'Ahmad Arshad',
      email: 'user@gmail.com',
      phone: '+92 300 1234567',
      role: UserRole.user,
      status: UserStatus.active,
      joinedDate: '2026-03-01',
      totalTrips: 12,
      totalViolations: 8,
      alertsToday: 2,
      safetyScore: 82,
    ),
    AppUser(
      id: 'u2',
      fullName: 'Ali Raza',
      email: 'ali@gmail.com',
      phone: '+92 301 5556677',
      role: UserRole.user,
      status: UserStatus.active,
      joinedDate: '2026-02-20',
      totalTrips: 9,
      totalViolations: 5,
      alertsToday: 1,
      safetyScore: 86,
    ),
    AppUser(
      id: 'u3',
      fullName: 'Ayesha Khan',
      email: 'ayesha@gmail.com',
      phone: '+92 302 8882233',
      role: UserRole.user,
      status: UserStatus.inactive,
      joinedDate: '2026-01-15',
      totalTrips: 6,
      totalViolations: 7,
      alertsToday: 0,
      safetyScore: 74,
    ),
    AppUser(
      id: 'u4',
      fullName: 'Usman Tariq',
      email: 'usman@gmail.com',
      phone: '+92 333 4445566',
      role: UserRole.user,
      status: UserStatus.active,
      joinedDate: '2026-02-11',
      totalTrips: 15,
      totalViolations: 11,
      alertsToday: 3,
      safetyScore: 68,
    ),
  ];

  static const List<Violation> violations = [
    Violation(
      id: 'v1',
      userId: 'u1',
      userName: 'Ahmad Arshad',
      type: ViolationType.texting,
      status: ViolationStatus.detected,
      date: '2026-03-26',
      time: '10:42 AM',
      location: 'Lahore Ring Road',
      snapshotUrl: 'assets/images/violation1.jpg',
      confidence: 0.93,
      tripId: 't1',
      notes: 'Driver detected using phone while driving.',
      isAlertGenerated: true,
    ),
    Violation(
      id: 'v2',
      userId: 'u2',
      userName: 'Ali Raza',
      type: ViolationType.calling,
      status: ViolationStatus.reviewed,
      date: '2026-03-26',
      time: '11:10 AM',
      location: 'Canal Road Lahore',
      snapshotUrl: 'assets/images/violation2.jpg',
      confidence: 0.89,
      tripId: 't2',
      notes: 'Calling detected with phone near ear.',
      isAlertGenerated: true,
    ),
    Violation(
      id: 'v3',
      userId: 'u3',
      userName: 'Ayesha Khan',
      type: ViolationType.sleeping,
      status: ViolationStatus.underReview,
      date: '2026-03-26',
      time: '12:05 PM',
      location: 'Motorway M2',
      snapshotUrl: 'assets/images/violation3.jpg',
      confidence: 0.96,
      tripId: 't3',
      notes: 'Eyes closed for a prolonged duration.',
      isAlertGenerated: true,
    ),
    Violation(
      id: 'v4',
      userId: 'u4',
      userName: 'Usman Tariq',
      type: ViolationType.smoking,
      status: ViolationStatus.detected,
      date: '2026-03-26',
      time: '01:25 PM',
      location: 'Ferozepur Road',
      snapshotUrl: 'assets/images/violation4.jpg',
      confidence: 0.87,
      tripId: 't4',
      notes: 'Smoking-like gesture detected.',
      isAlertGenerated: true,
    ),
    Violation(
      id: 'v5',
      userId: 'u1',
      userName: 'Ahmad Arshad',
      type: ViolationType.eating,
      status: ViolationStatus.detected,
      date: '2026-03-25',
      time: '04:15 PM',
      location: 'Johar Town',
      snapshotUrl: 'assets/images/violation5.jpg',
      confidence: 0.84,
      tripId: 't5',
      notes: 'Eating detected while driving.',
      isAlertGenerated: false,
    ),
    Violation(
      id: 'v6',
      userId: 'u2',
      userName: 'Ali Raza',
      type: ViolationType.lookingBack,
      status: ViolationStatus.markedWrong,
      date: '2026-03-25',
      time: '05:02 PM',
      location: 'DHA Phase 6',
      snapshotUrl: 'assets/images/violation6.jpg',
      confidence: 0.78,
      tripId: 't6',
      notes: 'Driver looked back; review later marked it wrong.',
      isAlertGenerated: true,
    ),
  ];

  static const List<AppAlert> alerts = [
    AppAlert(
      id: 'al1',
      userId: 'u1',
      userName: 'Ahmad Arshad',
      violationId: 'v1',
      violationType: ViolationType.texting,
      date: '2026-03-26',
      time: '10:42 AM',
      location: 'Lahore Ring Road',
      snapshotUrl: 'assets/images/violation1.jpg',
      status: AlertStatus.newAlert,
      message: 'Texting detected during active trip.',
    ),
    AppAlert(
      id: 'al2',
      userId: 'u2',
      userName: 'Ali Raza',
      violationId: 'v2',
      violationType: ViolationType.calling,
      date: '2026-03-26',
      time: '11:10 AM',
      location: 'Canal Road Lahore',
      snapshotUrl: 'assets/images/violation2.jpg',
      status: AlertStatus.acknowledged,
      message: 'Calling detected while driving.',
    ),
    AppAlert(
      id: 'al3',
      userId: 'u3',
      userName: 'Ayesha Khan',
      violationId: 'v3',
      violationType: ViolationType.sleeping,
      date: '2026-03-26',
      time: '12:05 PM',
      location: 'Motorway M2',
      snapshotUrl: 'assets/images/violation3.jpg',
      status: AlertStatus.newAlert,
      message: 'Sleeping/drowsiness detected.',
    ),
    AppAlert(
      id: 'al4',
      userId: 'u4',
      userName: 'Usman Tariq',
      violationId: 'v4',
      violationType: ViolationType.smoking,
      date: '2026-03-26',
      time: '01:25 PM',
      location: 'Ferozepur Road',
      snapshotUrl: 'assets/images/violation4.jpg',
      status: AlertStatus.resolved,
      message: 'Smoking detected and logged.',
    ),
  ];

  static const List<Trip> trips = [
    Trip(
      id: 't1',
      userId: 'u1',
      userName: 'Ahmad Arshad',
      date: '2026-03-26',
      startTime: '10:10 AM',
      endTime: '10:58 AM',
      duration: '48 mins',
      startLocation: 'Model Town',
      endLocation: 'Lahore Ring Road',
      totalViolations: 1,
      totalAlerts: 1,
      safetyScore: 85,
      isActive: false,
    ),
    Trip(
      id: 't2',
      userId: 'u1',
      userName: 'Ahmad Arshad',
      date: '2026-03-25',
      startTime: '03:30 PM',
      endTime: '04:20 PM',
      duration: '50 mins',
      startLocation: 'Johar Town',
      endLocation: 'Wapda Town',
      totalViolations: 2,
      totalAlerts: 1,
      safetyScore: 78,
      isActive: false,
    ),
    Trip(
      id: 't3',
      userId: 'u1',
      userName: 'Ahmad Arshad',
      date: '2026-03-24',
      startTime: '08:00 AM',
      endTime: '08:35 AM',
      duration: '35 mins',
      startLocation: 'Township',
      endLocation: 'PUCIT',
      totalViolations: 0,
      totalAlerts: 0,
      safetyScore: 96,
      isActive: false,
    ),
    Trip(
      id: 't4',
      userId: 'u1',
      userName: 'Ahmad Arshad',
      date: '2026-03-27',
      startTime: '09:00 AM',
      endTime: '--',
      duration: 'Active',
      startLocation: 'Home',
      endLocation: '--',
      totalViolations: 0,
      totalAlerts: 0,
      safetyScore: 100,
      isActive: true,
    ),
  ];

  static List<Violation> getViolationsForUser(String userId) {
    return violations.where((v) => v.userId == userId).toList();
  }

  static List<AppAlert> getAlertsForUser(String userId) {
    return alerts.where((a) => a.userId == userId).toList();
  }

  static List<Trip> getTripsForUser(String userId) {
    return trips.where((t) => t.userId == userId).toList();
  }

  static List<Violation> getPendingReviews() {
    return violations
        .where((v) => v.status == ViolationStatus.underReview)
        .toList();
  }

  static List<AppAlert> getTodayAlerts() {
    return alerts.where((a) => a.date == '2026-03-26').toList();
  }
}