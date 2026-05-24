import 'package:flutter/material.dart';

import '../../../../core/models/backend_violation.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../shared/widgets/detail_row.dart';

class SafetyScoreScreen extends StatelessWidget {
  const SafetyScoreScreen({super.key});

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

  int _calculateScore(List<BackendViolation> violations) {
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
    final userId = session?.userId;

    if (userId == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Safety Score'),
        ),
        body: const Center(
          child: Text('No active session found.'),
        ),
      );
    }

    print('Current session userId: $userId');
    print('Current session email: ${session?.email}');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety Score'),
      ),
      body: FutureBuilder<List<BackendViolation>>(
        future: DataApiService().getViolationsByUser(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final violations = snapshot.data ?? [];

          print(
            'Violations loaded for score: ${violations.map((v) => '${v.type} - ${v.userId}').toList()}',
          );

          final score = _calculateScore(violations);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Current Safety Score',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '$score%',
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: score / 100,
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        DetailRow(
                          label: 'Total Violations',
                          value: violations.length.toString(),
                          icon: Icons.warning_amber_rounded,
                        ),
                        DetailRow(
                          label: 'Score Formula',
                          value: '100 - weighted deductions',
                          icon: Icons.calculate_outlined,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
               Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Applied Deductions',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (violations.isEmpty)
                          const Text('No deductions applied.')
                        else
                          ...violations
                              .where((v) {
                                final status = v.status.toUpperCase();
                                return status != 'MARKED_WRONG' &&
                                    status != 'DELETED';
                              })
                              .map(
                                (v) => DetailRow(
                                  label: v.type,
                                  value: '-${_deductionForViolation(v.type)}',
                                  icon: Icons.warning_amber_rounded,
                                ),
                              ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}