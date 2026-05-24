class BackendViolation {
  final int id;
  final String type;
  final String status;
  final String date;
  final String time;
  final String location;
  final String snapshotUrl;
  final double confidence;
  final String notes;
  final bool alertGenerated;
  final int? userId;
  final String? userName;

  BackendViolation({
    required this.id,
    required this.type,
    required this.status,
    required this.date,
    required this.time,
    required this.location,
    required this.snapshotUrl,
    required this.confidence,
    required this.notes,
    required this.alertGenerated,
    required this.userId,
    required this.userName,
  });

  factory BackendViolation.fromJson(Map<String, dynamic> json) {
    return BackendViolation(
      id: json['id'],
      type: json['type'] ?? '',
      status: json['status'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      location: json['location'] ?? '',
      snapshotUrl: json['snapshotUrl'] ?? '',
      confidence: (json['confidence'] ?? 0).toDouble(),
      notes: json['notes'] ?? '',
      alertGenerated: json['alertGenerated'] ?? false,
      userId: json['userId'],
      userName: json['userName'],
    );
  }
}