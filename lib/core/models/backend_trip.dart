class BackendTrip {
  final int id;
  final String date;
  final String startTime;
  final String endTime;
  final String duration;
  final String startLocation;
  final String endLocation;
  final int totalViolations;
  final int totalAlerts;
  final double safetyScore;
  final bool active;
  final int? userId;
  final String? userName;

  BackendTrip({
    required this.id,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.startLocation,
    required this.endLocation,
    required this.totalViolations,
    required this.totalAlerts,
    required this.safetyScore,
    required this.active,
    required this.userId,
    required this.userName,
  });

  factory BackendTrip.fromJson(Map<String, dynamic> json) {
    return BackendTrip(
      id: json['id'],
      date: json['date'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      duration: json['duration'] ?? '',
      startLocation: json['startLocation'] ?? '',
      endLocation: json['endLocation'] ?? '',
      totalViolations: json['totalViolations'] ?? 0,
      totalAlerts: json['totalAlerts'] ?? 0,
      safetyScore: (json['safetyScore'] ?? 0).toDouble(),
      active: json['active'] ?? false,
      userId: json['userId'],
      userName: json['userName'],
    );
  }
}