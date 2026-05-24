import 'package:flutter/material.dart';

import '../../../../core/models/backend_violation.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/dashboard_card.dart';
import '../../common/presentation/alerts_list_screen.dart';
import '../../common/presentation/violations_list_screen.dart';
import '../../monitoring/presentation/live_monitoring_screen.dart';
import 'profile_screen.dart';
import 'safety_score_screen.dart';
import 'trips_list_screen.dart';

class UserDashboardScreen extends StatelessWidget {
  const UserDashboardScreen({super.key});

  int _deductionForViolation(String type) {
    switch (type.toUpperCase()) {
      case 'SLEEPING':
        return 20;
      case 'TEXTING':
        return 15;
      case 'CALLING':
        return 10;
      case 'SMOKING':
        return 8;
      case 'LOOKING_BACK':
        return 7;
      case 'EATING':
        return 5;
      default:
        return 0;
    }
  }

  int _calculateSafetyScore(List<BackendViolation> violations) {
    int totalDeduction = 0;

    for (final violation in violations) {
      final status = violation.status.toUpperCase();

      if (status == 'MARKED_WRONG' || status == 'DELETED') {
        continue;
      }

      totalDeduction += _deductionForViolation(violation.type);
    }

    return (100 - totalDeduction).clamp(0, 100);
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionManager.currentSession;
    final api = DataApiService();
    final userId = session?.userId ?? 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Dashboard'),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: Future.wait([
          api.getViolationsByUser(userId),
          api.getTripsByUser(userId),
          api.getAlertsByUser(userId),
        ]),
        builder: (context, snapshot) {
          final violations = snapshot.hasData
              ? (snapshot.data![0] as List<BackendViolation>)
              : <BackendViolation>[];
          final tripsCount =
              snapshot.hasData ? (snapshot.data![1] as List).length : 0;
          final alertsCount =
              snapshot.hasData ? (snapshot.data![2] as List).length : 0;

          final violationsCount = violations.length;
          final safetyScore = _calculateSafetyScore(violations);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _welcomeCard(session?.fullName ?? 'User'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    DashboardCard(
                      title: 'Violations',
                      value: snapshot.connectionState == ConnectionState.waiting
                          ? '--'
                          : violationsCount.toString(),
                      icon: Icons.warning_amber_rounded,
                      backgroundColor: AppTheme.violationLight,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ViolationsListScreen(
                              title: 'My Violations',
                              showOnlyCurrentUser: true,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    DashboardCard(
                      title: 'Trips',
                      value: snapshot.connectionState == ConnectionState.waiting
                          ? '--'
                          : tripsCount.toString(),
                      icon: Icons.route_outlined,
                      backgroundColor: AppTheme.tripsLight,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TripsListScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    DashboardCard(
                      title: 'Safety Score',
                      value: snapshot.connectionState == ConnectionState.waiting
                          ? '--'
                          : '${safetyScore.toInt()}%',
                      icon: Icons.shield_outlined,
                      backgroundColor: AppTheme.safetyLight,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SafetyScoreScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    DashboardCard(
                      title: 'Alerts',
                      value: snapshot.connectionState == ConnectionState.waiting
                          ? '--'
                          : alertsCount.toString(),
                      icon: Icons.notifications_active_outlined,
                      backgroundColor: AppTheme.alertsLight,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AlertsListScreen(
                              title: 'My Alerts',
                              showOnlyCurrentUser: true,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _menuTile(
                  context: context,
                  icon: Icons.videocam_outlined,
                  title: 'Start Live Monitoring',
                  subtitle: 'Open front camera and start real-time monitoring',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LiveMonitoringScreen(),
                      ),
                    );
                  },
                ),
                _menuTile(
                  context: context,
                  icon: Icons.history,
                  title: 'Violation History',
                  subtitle: 'View complete history of your violations',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ViolationsListScreen(
                          title: 'Violation History',
                          showOnlyCurrentUser: true,
                        ),
                      ),
                    );
                  },
                ),
                _menuTile(
                  context: context,
                  icon: Icons.photo_library_outlined,
                  title: 'Alerts & Evidence',
                  subtitle: 'Check alert details and evidence snapshots',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AlertsListScreen(
                          title: 'Alerts & Evidence',
                          showOnlyCurrentUser: true,
                        ),
                      ),
                    );
                  },
                ),
                _menuTile(
                  context: context,
                  icon: Icons.person_outline,
                  title: 'Profile',
                  subtitle: 'View and manage your account information',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProfileScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _welcomeCard(String name) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppTheme.alertsLight,
            child: const Icon(
              Icons.person,
              color: AppTheme.primaryBlue,
              size: 30,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: Colors.grey.shade100,
          child: Icon(icon),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}