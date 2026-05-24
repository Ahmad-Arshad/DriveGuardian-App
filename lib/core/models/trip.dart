class Trip {
  final String id;
  final String userId;
  final String userName;
  final String date;
  final String startTime;
  final String endTime;
  final String duration;
  final String startLocation;
  final String endLocation;
  final int totalViolations;
  final int totalAlerts;
  final double safetyScore;
  final bool isActive;

  const Trip({
    required this.id,
    required this.userId,
    required this.userName,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.startLocation,
    required this.endLocation,
    required this.totalViolations,
    required this.totalAlerts,
    required this.safetyScore,
    required this.isActive,
  });

  Trip copyWith({
    String? id,
    String? userId,
    String? userName,
    String? date,
    String? startTime,
    String? endTime,
    String? duration,
    String? startLocation,
    String? endLocation,
    int? totalViolations,
    int? totalAlerts,
    double? safetyScore,
    bool? isActive,
  }) {
    return Trip(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
      startLocation: startLocation ?? this.startLocation,
      endLocation: endLocation ?? this.endLocation,
      totalViolations: totalViolations ?? this.totalViolations,
      totalAlerts: totalAlerts ?? this.totalAlerts,
      safetyScore: safetyScore ?? this.safetyScore,
      isActive: isActive ?? this.isActive,
    );
  }
}