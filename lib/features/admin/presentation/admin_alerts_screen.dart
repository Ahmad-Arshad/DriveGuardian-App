import 'package:flutter/material.dart';

import '../../../../core/models/backend_alert.dart';
import '../../../../core/models/backend_violation.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../shared/widgets/info_tile.dart';
import '../../common/presentation/violation_detail_screen.dart';

class AdminAlertsScreen extends StatelessWidget {
  const AdminAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final api = DataApiService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alerts Today'),
      ),
      body: FutureBuilder<List<BackendAlert>>(
        future: api.getAlerts(),
        builder: (context, alertSnapshot) {
          if (alertSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (alertSnapshot.hasError) {
            return Center(child: Text('Error: ${alertSnapshot.error}'));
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
                    final violations = await api.getViolations();

                    BackendViolation? match;

                    for (final v in violations) {
                      if (v.type == alert.violationType &&
                          v.date == alert.date &&
                          v.time == alert.time &&
                          v.userId == alert.userId) {
                        match = v;
                        break;
                      }
                    }

                    if (match == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Violation not found'),
                        ),
                      );
                      return;
                    }

                    if (!context.mounted) return;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ViolationDetailScreen(violation: match!),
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