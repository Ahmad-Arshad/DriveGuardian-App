class BackendAlert {
  final int id;
  final String violationType;
  final String status;
  final String date;
  final String time;
  final String location;
  final String snapshotUrl;
  final String message;
  final int? userId;
  final String? userName;

  BackendAlert({
    required this.id,
    required this.violationType,
    required this.status,
    required this.date,
    required this.time,
    required this.location,
    required this.snapshotUrl,
    required this.message,
    required this.userId,
    required this.userName,
  });

  factory BackendAlert.fromJson(Map<String, dynamic> json) {
    return BackendAlert(
      id: json['id'],
      violationType: json['violationType'] ?? '',
      status: json['status'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      location: json['location'] ?? '',
      snapshotUrl: json['snapshotUrl'] ?? '',
      message: json['message'] ?? '',
      userId: json['userId'],
      userName: json['userName'],
    );
  }
}