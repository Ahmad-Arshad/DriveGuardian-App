import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_session.dart';

class SessionManager {
  static AppSession? _currentSession;

  static const String _sessionKey = 'app_session';

  static AppSession? get currentSession => _currentSession;

  static bool get isLoggedIn => _currentSession != null;

  static Future<void> setSession(AppSession session) async {
    _currentSession = session;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _sessionKey,
      jsonEncode({
        'userId': session.userId,
        'fullName': session.fullName,
        'email': session.email,
        'role': session.role,
      }),
    );
  }

  static Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_sessionKey);

    if (raw == null || raw.isEmpty) {
      _currentSession = null;
      return;
    }

    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      _currentSession = AppSession(
        userId: data['userId'],
        fullName: data['fullName'] ?? '',
        email: data['email'] ?? '',
        role: data['role'] ?? '',
      );
    } catch (_) {
      _currentSession = null;
      await prefs.remove(_sessionKey);
    }
  }

  static Future<void> clearSession() async {
    _currentSession = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}