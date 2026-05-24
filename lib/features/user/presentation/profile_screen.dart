import 'package:flutter/material.dart';

import '../../../../core/models/backend_user.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../shared/widgets/detail_row.dart';
import '../../auth/presentation/role_selection_screen.dart';
import 'change_password_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();

  bool isEditing = false;
  bool isSaving = false;

  Future<BackendUser?> _loadProfile() async {
    final session = SessionManager.currentSession;
    if (session == null) return null;

    return DataApiService().getUserById(session.userId);
  }

  Future<void> _logout(BuildContext context) async {
    await SessionManager.clearSession();

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
      (route) => false,
    );
  }

  Future<void> _saveProfile(BackendUser user) async {
    final session = SessionManager.currentSession;
    if (session == null) return;

    if (fullNameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields.')),
      );
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      await DataApiService().updateProfile(
        userId: session.userId,
        fullName: fullNameController.text.trim(),
        phone: phoneController.text.trim(),
      );

      SessionManager.setSession(
        session.copyWith(fullName: fullNameController.text.trim()),
      );

      if (!mounted) return;

      setState(() {
        isEditing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionManager.currentSession;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: FutureBuilder<BackendUser?>(
        future: _loadProfile(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = snapshot.data;

          if (user == null && session == null) {
            return const Center(
              child: Text('No user session found.'),
            );
          }

          final name = user?.fullName ?? session?.fullName ?? '';
          final email = user?.email ?? session?.email ?? '';
          final phone = user?.phone ?? '';
          final role = user?.role ?? session?.role ?? '';
          final status = user?.status ?? '';
          final safetyScore = user?.safetyScore ?? 0.0;

          if (!isEditing) {
            fullNameController.text = name;
            phoneController.text = phone;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: Colors.blue.shade50,
                        child: Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.blue.shade700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        email,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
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
                        if (!isEditing) ...[
                          DetailRow(
                            label: 'Full Name',
                            value: name,
                            icon: Icons.person_outline,
                          ),
                          DetailRow(
                            label: 'Email',
                            value: email,
                            icon: Icons.email_outlined,
                          ),
                          DetailRow(
                            label: 'Phone',
                            value: phone,
                            icon: Icons.phone_outlined,
                          ),
                          DetailRow(
                            label: 'Role',
                            value: role,
                            icon: Icons.badge_outlined,
                          ),
                          DetailRow(
                            label: 'Status',
                            value: status,
                            icon: Icons.verified_user_outlined,
                          ),
                          DetailRow(
                            label: 'Safety Score',
                            value: '${safetyScore.toStringAsFixed(0)}%',
                            icon: Icons.shield_outlined,
                          ),
                        ] else ...[
                          TextField(
                            controller: fullNameController,
                            decoration: const InputDecoration(
                              labelText: 'Full Name',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              labelText: 'Phone',
                              prefixIcon: Icon(Icons.phone_outlined),
                            ),
                          ),
                          const SizedBox(height: 16),
                          DetailRow(
                            label: 'Email',
                            value: email,
                            icon: Icons.email_outlined,
                          ),
                          DetailRow(
                            label: 'Role',
                            value: role,
                            icon: Icons.badge_outlined,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (!isEditing)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          isEditing = true;
                        });
                      },
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Edit Profile'),
                    ),
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isSaving
                              ? null
                              : () {
                                  setState(() {
                                    isEditing = false;
                                  });
                                },
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: isSaving || user == null
                              ? null
                              : () => _saveProfile(user),
                          icon: isSaving
                              ? const SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.save_outlined),
                          label: Text(isSaving ? 'Saving...' : 'Save'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ChangePasswordScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.lock_reset_outlined),
                    label: const Text('Change Password'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _logout(context),
                    icon: const Icon(Icons.logout),
                    label: const Text('Logout'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

