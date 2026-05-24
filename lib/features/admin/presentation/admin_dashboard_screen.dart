import 'package:flutter/material.dart';

import '../../../../core/models/backend_violation.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/dashboard_card.dart';
import '../../common/presentation/violations_list_screen.dart';
import 'admin_alerts_screen.dart';
import 'admin_reviews_screen.dart';
import 'admin_users_screen.dart';
import '../../../../core/services/session_manager.dart';
import '../../auth/presentation/role_selection_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final api = DataApiService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),

        // ✅ ADDED LOGOUT BUTTON
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              await SessionManager.clearSession();

              if (!context.mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const RoleSelectionScreen(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: FutureBuilder<List<dynamic>>(
        future: Future.wait([
          api.getUsers(),
          api.getViolations(),
          api.getAlerts(),
        ]),
        builder: (context, snapshot) {
          final users = snapshot.hasData ? (snapshot.data![0] as List) : <dynamic>[];
          final violations = snapshot.hasData ? (snapshot.data![1] as List<BackendViolation>) : <BackendViolation>[];
          final alerts = snapshot.hasData ? (snapshot.data![2] as List) : <dynamic>[];

          final usersCount = users.length;
          final violationsCount = violations.length;
          final pendingReviewsCount = violations
              .where((v) => v.status.toUpperCase() == 'UNDER_REVIEW')
              .length;
          final alertsTodayCount = alerts.length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    DashboardCard(
                      title: 'Users',
                      value: snapshot.connectionState == ConnectionState.waiting
                          ? '--'
                          : usersCount.toString(),
                      icon: Icons.groups_outlined,
                      backgroundColor: AppTheme.tripsLight,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminUsersScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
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
                              title: 'All Violations',
                              showOnlyCurrentUser: false,
                            ),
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
                      title: 'Pending Reviews',
                      value: snapshot.connectionState == ConnectionState.waiting
                          ? '--'
                          : pendingReviewsCount.toString(),
                      icon: Icons.fact_check_outlined,
                      backgroundColor: AppTheme.safetyLight,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminReviewsScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    DashboardCard(
                      title: 'Alerts Today',
                      value: snapshot.connectionState == ConnectionState.waiting
                          ? '--'
                          : alertsTodayCount.toString(),
                      icon: Icons.notifications_active_outlined,
                      backgroundColor: AppTheme.alertsLight,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminAlertsScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _sectionHeader('Recent Violations'),
                const SizedBox(height: 10),
                ...violations.take(4).map(
                  (violation) => Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppTheme.violationLight,
                        child: const Icon(Icons.warning_amber_rounded),
                      ),
                      title: Text(violation.userName ?? 'Unknown'),
                      subtitle: Text(
                        '${violation.type} • ${violation.time} • ${violation.location}',
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ViolationsListScreen(
                              title: 'All Violations',
                              showOnlyCurrentUser: false,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _sectionHeader('Quick Notes'),
                const SizedBox(height: 10),
                _infoBox(
                  icon: Icons.info_outline,
                  text:
                      'Admin can review violations, manage users, check alerts, and inspect pending reviews.',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _sectionHeader(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _infoBox({
    required IconData icon,
    required String text,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.primaryBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppTheme.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}