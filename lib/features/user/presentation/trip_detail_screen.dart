import 'package:flutter/material.dart';

import '../../../../core/models/backend_trip.dart';
import '../../../../shared/widgets/detail_row.dart';

class TripDetailScreen extends StatelessWidget {
  final BackendTrip trip;

  const TripDetailScreen({
    super.key,
    required this.trip,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                DetailRow(
                  label: 'Date',
                  value: trip.date,
                  icon: Icons.calendar_today_outlined,
                ),
                DetailRow(
                  label: 'Start Time',
                  value: trip.startTime,
                  icon: Icons.play_arrow_outlined,
                ),
                DetailRow(
                  label: 'End Time',
                  value: trip.endTime,
                  icon: Icons.stop_outlined,
                ),
                DetailRow(
                  label: 'Duration',
                  value: trip.duration,
                  icon: Icons.timelapse_outlined,
                ),
                DetailRow(
                  label: 'Start Location',
                  value: trip.startLocation,
                  icon: Icons.location_on_outlined,
                ),
                DetailRow(
                  label: 'End Location',
                  value: trip.endLocation,
                  icon: Icons.flag_outlined,
                ),
                DetailRow(
                  label: 'Violations',
                  value: trip.totalViolations.toString(),
                  icon: Icons.warning_amber_rounded,
                ),
                DetailRow(
                  label: 'Alerts',
                  value: trip.totalAlerts.toString(),
                  icon: Icons.notifications_active_outlined,
                ),
                DetailRow(
                  label: 'Safety Score',
                  value: '${trip.safetyScore.toStringAsFixed(0)}%',
                  icon: Icons.shield_outlined,
                ),
                DetailRow(
                  label: 'Status',
                  value: trip.active ? 'Active' : 'Completed',
                  icon: Icons.circle_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}