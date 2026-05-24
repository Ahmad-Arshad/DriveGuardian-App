import 'package:flutter/material.dart';

import 'core/services/session_manager.dart';
import 'features/admin/presentation/admin_dashboard_screen.dart';
import 'features/auth/presentation/role_selection_screen.dart';
import 'features/user/presentation/user_dashboard_screen.dart';

class DriveGuardianApp extends StatelessWidget {
  const DriveGuardianApp({super.key});

  @override
  Widget build(BuildContext context) {
    final session = SessionManager.currentSession;

    Widget home;

    if (session == null) {
      home = const RoleSelectionScreen();
    } else if (session.isAdmin) {
      home = const AdminDashboardScreen();
    } else {
      home = const UserDashboardScreen();
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DriveGuardian',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: home,
    );
  }
}