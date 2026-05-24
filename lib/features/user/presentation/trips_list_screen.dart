import 'package:flutter/material.dart';

import '../../../../core/models/backend_trip.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../shared/widgets/info_tile.dart';
import 'trip_detail_screen.dart';

class TripsListScreen extends StatelessWidget {
  const TripsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final api = DataApiService();
    final sessionUserId = SessionManager.currentSession?.userId;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Trips'),
      ),
      body: FutureBuilder<List<BackendTrip>>(
        future: api.getTripsByUser(sessionUserId ?? 1),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final trips = snapshot.data ?? [];

          if (trips.isEmpty) {
            return const Center(child: Text('No trips found.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: trips.length,
            itemBuilder: (context, index) {
              final trip = trips[index];

              return InfoTile(
                title: '${trip.date} • ${trip.duration}',
                subtitle:
                    '${trip.startLocation} → ${trip.endLocation} • Score: ${trip.safetyScore.toStringAsFixed(0)}%',
                leadingIcon: Icons.route_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TripDetailScreen(trip: trip),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}