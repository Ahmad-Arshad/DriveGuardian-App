import 'package:flutter/material.dart';

import '../../../../core/models/backend_violation.dart';
import '../../../../core/services/data_api_service.dart';
import '../../common/presentation/violation_detail_screen.dart';

class AdminReviewsScreen extends StatefulWidget {
  const AdminReviewsScreen({super.key});

  @override
  State<AdminReviewsScreen> createState() => _AdminReviewsScreenState();
}

class _AdminReviewsScreenState extends State<AdminReviewsScreen> {
  final api = DataApiService();
  late Future<List<BackendViolation>> _violationsFuture;

  @override
  void initState() {
    super.initState();
    _violationsFuture = api.getViolations();
  }

  Future<void> _refresh() async {
    setState(() {
      _violationsFuture = api.getViolations();
    });
    await _violationsFuture;
  }

  Future<void> _approve(int id) async {
    await api.approveViolation(id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Violation approved')),
    );
    await _refresh();
  }

  Future<void> _decline(int id) async {
    await api.markWrongViolation(id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Violation declined / marked wrong')),
    );
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pending Reviews'),
      ),
      body: FutureBuilder<List<BackendViolation>>(
        future: _violationsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final pending = (snapshot.data ?? [])
              .where((v) => v.status.toUpperCase() == 'UNDER_REVIEW')
              .toList();

          if (pending.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                children: [
                  SizedBox(height: 250),
                  Center(child: Text('No pending reviews.')),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: pending.length,
              itemBuilder: (context, index) {
                final violation = pending[index];

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const CircleAvatar(
                            child: Icon(Icons.rate_review_outlined),
                          ),
                          title: Text(violation.type),
                          subtitle: Text(
                            '${violation.userName ?? ''} • ${violation.date} • ${violation.time}',
                          ),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ViolationDetailScreen(
                                  violation: violation,
                                ),
                              ),
                            );
                            await _refresh();
                          },
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => _decline(violation.id),
                                child: const Text('Decline'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => _approve(violation.id),
                                child: const Text('Approve'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}