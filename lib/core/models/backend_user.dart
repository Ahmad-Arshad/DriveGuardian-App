class BackendUser {
  final int id;
  final String fullName;
  final String email;
  final String phone;
  final String role;
  final String status;
  final double safetyScore;

  BackendUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    required this.status,
    required this.safetyScore,
  });

  factory BackendUser.fromJson(Map<String, dynamic> json) {
    return BackendUser(
      id: json['id'],
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      role: json['role'] ?? '',
      status: json['status'] ?? '',
      safetyScore: (json['safetyScore'] ?? 0).toDouble(),
    );
  }
}