enum UserRole {
  admin,
  user,
}

enum UserStatus {
  active,
  inactive,
}

class AppUser {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final UserRole role;
  final UserStatus status;
  final String joinedDate;
  final int totalTrips;
  final int totalViolations;
  final int alertsToday;
  final double safetyScore;
  final String? profileImage;

  const AppUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    required this.status,
    required this.joinedDate,
    required this.totalTrips,
    required this.totalViolations,
    required this.alertsToday,
    required this.safetyScore,
    this.profileImage,
  });

  bool get isActive => status == UserStatus.active;

  String get roleLabel => role == UserRole.admin ? 'Admin' : 'User';

  String get statusLabel => status == UserStatus.active ? 'Active' : 'Inactive';

  AppUser copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    UserRole? role,
    UserStatus? status,
    String? joinedDate,
    int? totalTrips,
    int? totalViolations,
    int? alertsToday,
    double? safetyScore,
    String? profileImage,
  }) {
    return AppUser(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      status: status ?? this.status,
      joinedDate: joinedDate ?? this.joinedDate,
      totalTrips: totalTrips ?? this.totalTrips,
      totalViolations: totalViolations ?? this.totalViolations,
      alertsToday: alertsToday ?? this.alertsToday,
      safetyScore: safetyScore ?? this.safetyScore,
      profileImage: profileImage ?? this.profileImage,
    );
  }
}