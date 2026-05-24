import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/backend_alert.dart';
import '../models/backend_trip.dart';
import '../models/backend_user.dart';
import '../models/backend_violation.dart';

class DataApiService {
  static const String baseUrl = 'http://172.16.17.142:8080';

  Future<List<BackendUser>> getUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => BackendUser.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }

  Future<List<BackendViolation>> getViolations() async {
    final response = await http.get(Uri.parse('$baseUrl/violations'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => BackendViolation.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load violations');
    }
  }

  Future<List<BackendViolation>> getViolationsByUser(int userId) async {
    final response =
        await http.get(Uri.parse('$baseUrl/violations/user/$userId'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => BackendViolation.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load user violations');
    }
  }

  Future<List<BackendAlert>> getAlerts() async {
    final response = await http.get(Uri.parse('$baseUrl/alerts'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => BackendAlert.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load alerts');
    }
  }

  Future<List<BackendAlert>> getAlertsByUser(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/alerts/user/$userId'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => BackendAlert.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load user alerts');
    }
  }

  Future<List<BackendTrip>> getTrips() async {
    final response = await http.get(Uri.parse('$baseUrl/trips'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => BackendTrip.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load trips');
    }
  }

  Future<List<BackendTrip>> getTripsByUser(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/trips/user/$userId'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => BackendTrip.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load user trips');
    }
  }

    Future<void> approveViolation(int violationId) async {
    final response = await http.put(
      Uri.parse('$baseUrl/violations/$violationId/approve'),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to approve violation');
    }
  }

  Future<void> markWrongViolation(int violationId) async {
    final response = await http.put(
      Uri.parse('$baseUrl/violations/$violationId/mark-wrong'),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to mark violation wrong');
    }
  }

  Future<void> deleteViolation(int violationId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/violations/$violationId'),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to delete violation');
    }
  }

  Future<void> updateUserStatus(int userId, String status) async {
    final response = await http.put(
      Uri.parse('$baseUrl/users/$userId/status?status=$status'),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to update user status');
    }
  }

  Future<void> updateProfile({
    required int userId,
    required String fullName,
    required String phone,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/users/$userId/profile'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'fullName': fullName, 'phone': phone}),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final data = jsonDecode(response.body);
      throw Exception(data['message'] ?? 'Failed to update profile');
    }
  }

  Future<void> changePassword({
    required int userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/users/$userId/change-password'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final data = jsonDecode(response.body);
      throw Exception(data['message'] ?? 'Failed to change password');
    }
  }

  Future<BackendUser?> getUserById(int userId) async {
    final users = await getUsers();

    try {
      return users.firstWhere((user) => user.id == userId);
    } catch (_) {
      return null;
    }
  }

  Future<void> createViolationFromDetection({
    required int userId,
    required String type,
    required String location,
    required String snapshotUrl,
    required double confidence,
    required String notes,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/violations'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userId': userId,
        'type': type,
        'location': location,
        'snapshotUrl': snapshotUrl,
        'confidence': confidence,
        'notes': notes,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final data = jsonDecode(response.body);
      throw Exception(data['message'] ?? 'Failed to create violation');
    }
  }
}