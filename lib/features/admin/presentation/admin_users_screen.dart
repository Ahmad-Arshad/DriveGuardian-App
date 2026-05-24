import 'package:flutter/material.dart';

import '../../../../core/models/backend_user.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../shared/widgets/info_tile.dart';
import '../../../../shared/widgets/status_chip.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  final api = DataApiService();
  late Future<List<BackendUser>> _usersFuture;

  @override
  void initState() {
    super.initState();
    _usersFuture = api.getUsers();
  }

  Future<void> _refreshUsers() async {
    setState(() {
      _usersFuture = api.getUsers();
    });
    await _usersFuture;
  }

  Future<void> _toggleStatus(BackendUser user) async {
    final newStatus =
        user.status.toUpperCase() == 'ACTIVE' ? 'INACTIVE' : 'ACTIVE';

    try {
      await api.updateUserStatus(user.id, newStatus);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('User ${newStatus.toLowerCase()}')),
      );

      await _refreshUsers();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString().replaceFirst('Exception: ', '')}')),
      );
    }
  }

  Widget _statusChip(BackendUser user) {
    return user.status.toUpperCase() == 'ACTIVE'
        ? StatusChip.active()
        : StatusChip.inactive();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Users'),
      ),
      body: FutureBuilder<List<BackendUser>>(
        future: _usersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final users = snapshot.data ?? [];

          if (users.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refreshUsers,
              child: ListView(
                children: [
                  SizedBox(height: 250),
                  Center(child: Text('No users found.')),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refreshUsers,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        InfoTile(
                          title: user.fullName,
                          subtitle:
                              '${user.email} • Score: ${user.safetyScore.toStringAsFixed(0)}%',
                          leadingIcon: Icons.person_outline,
                          trailing: _statusChip(user),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => _toggleStatus(user),
                                child: Text(
                                  user.status.toUpperCase() == 'ACTIVE'
                                      ? 'Deactivate'
                                      : 'Activate',
                                ),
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