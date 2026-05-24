class AppSession {
  final int userId;
  final String fullName;
  final String email;
  final String role;

  AppSession({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
  });

  bool get isAdmin => role.toUpperCase() == 'ADMIN';
  bool get isUser => role.toUpperCase() == 'USER';

  AppSession copyWith({
    int? userId,
    String? fullName,
    String? email,
    String? role,
  }) {
    return AppSession(
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      role: role ?? this.role,
    );
  }
}