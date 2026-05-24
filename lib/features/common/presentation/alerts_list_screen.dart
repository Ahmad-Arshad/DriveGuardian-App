import 'package:flutter/material.dart';

import '../../../../core/models/backend_alert.dart';
import '../../../../core/models/backend_violation.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../shared/widgets/info_tile.dart';
import 'violation_detail_screen.dart';

class AlertsListScreen extends StatelessWidget {
  final String title;
  final bool showOnlyCurrentUser;

  const AlertsListScreen({
    super.key,
    required this.title,
    required this.showOnlyCurrentUser,
  });

  @override
  Widget build(BuildContext context) {
    final api = DataApiService();
    final sessionUserId = SessionManager.currentSession?.userId;
    final future = showOnlyCurrentUser
        ? api.getAlertsByUser(sessionUserId ?? 1)
        : api.getAlerts();

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: FutureBuilder<List<BackendAlert>>(
        future: future,
        builder: (context, alertSnapshot) {
          if (alertSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (alertSnapshot.hasError) {
            return Center(
              child: Text('Error: ${alertSnapshot.error}'),
            );
          }

          final alerts = alertSnapshot.data ?? [];

          if (alerts.isEmpty) {
            return const Center(child: Text('No alerts found.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: alerts.length,
            itemBuilder: (context, index) {
              final alert = alerts[index];

              return InfoTile(
                title: alert.violationType,
                subtitle:
                    '${alert.userName ?? ''} • ${alert.date} • ${alert.time}',
                leadingIcon: Icons.notifications_active_outlined,
                onTap: () async {
                  try {
                    final violations = showOnlyCurrentUser
                        ? await api.getViolationsByUser(sessionUserId ?? 1)
                        : await api.getViolations();

                    BackendViolation? matchingViolation;
                    for (final v in violations) {
                      if (v.type == alert.violationType &&
                          v.date == alert.date &&
                          v.time == alert.time &&
                          v.userId == alert.userId) {
                        matchingViolation = v;
                        break;
                      }
                    }

                    if (matchingViolation == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Related violation not found'),
                        ),
                      );
                      return;
                    }

                    if (!context.mounted) return;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ViolationDetailScreen(
                          violation: matchingViolation!,
                        ),
                      ),
                    );
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error: $e')),
                    );
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}