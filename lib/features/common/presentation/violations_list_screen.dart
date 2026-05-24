import 'package:flutter/material.dart';

import '../../../../core/models/backend_violation.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../shared/widgets/info_tile.dart';
import 'violation_detail_screen.dart';

class ViolationsListScreen extends StatefulWidget {
  final String title;
  final bool showOnlyCurrentUser;

  const ViolationsListScreen({
    super.key,
    required this.title,
    required this.showOnlyCurrentUser,
  });

  @override
  State<ViolationsListScreen> createState() => _ViolationsListScreenState();
}

class _ViolationsListScreenState extends State<ViolationsListScreen> {
  final api = DataApiService();
  late Future<List<BackendViolation>> _future;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final sessionUserId = SessionManager.currentSession?.userId;
    _future = widget.showOnlyCurrentUser
        ? api.getViolationsByUser(sessionUserId ?? 1)
        : api.getViolations();
  }

  Future<void> _refresh() async {
    setState(() {
      _loadData();
    });
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: FutureBuilder<List<BackendViolation>>(
        future: _future,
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

          if (violations.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                children: [
                  SizedBox(height: 250),
                  Center(child: Text('No violations found.')),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: violations.length,
              itemBuilder: (context, index) {
                final violation = violations[index];

                return InfoTile(
                  title: violation.type,
                  subtitle:
                      '${violation.userName ?? ''} • ${violation.date} • ${violation.time}',
                  leadingIcon: Icons.warning_amber_rounded,
                  onTap: () async {
                    final changed = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ViolationDetailScreen(
                          violation: violation,
                        ),
                      ),
                    );

                    if (changed == true) {
                      await _refresh();
                    }
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}