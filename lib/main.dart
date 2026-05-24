// import 'package:flutter/material.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const DriveGuardianApp());
// }

// class DriveGuardianApp extends StatelessWidget {
//   const DriveGuardianApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'DriveGuardian',
//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
//         scaffoldBackgroundColor: const Color(0xFFF7F9FC),
//       ),
//       home: const RoleSelectionScreen(),
//     );
//   }
// }

// class RoleSelectionScreen extends StatelessWidget {
//   const RoleSelectionScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Spacer(),
//               const Icon(
//                 Icons.shield_outlined,
//                 size: 72,
//                 color: Color(0xFF1565C0),
//               ),
//               const SizedBox(height: 20),
//               const Text(
//                 'DriveGuardian',
//                 style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               const Text(
//                 'Driver monitoring and violation tracking system.',
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.black54,
//                 ),
//               ),
//               const SizedBox(height: 40),
//               SizedBox(
//                 width: double.infinity,
//                 height: 54,
//                 child: ElevatedButton.icon(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => const LoginScreen(role: 'user'),
//                       ),
//                     );
//                   },
//                   icon: const Icon(Icons.person_outline),
//                   label: const Text('Continue as User'),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               SizedBox(
//                 width: double.infinity,
//                 height: 54,
//                 child: ElevatedButton.icon(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => const LoginScreen(role: 'admin'),
//                       ),
//                     );
//                   },
//                   icon: const Icon(Icons.admin_panel_settings_outlined),
//                   label: const Text('Continue as Admin'),
//                 ),
//               ),
//               const Spacer(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class LoginScreen extends StatefulWidget {
//   final String role;

//   const LoginScreen({super.key, required this.role});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();

//   void login() {
//     if (widget.role == 'admin') {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const UserDashboardScreen()),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isAdmin = widget.role == 'admin';

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(isAdmin ? 'Admin Login' : 'User Login'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: isAdmin ? Colors.orange.shade50 : Colors.blue.shade50,
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Text(
//                 isAdmin
//                     ? 'Admin can monitor all users and review violations.'
//                     : 'User can view personal trips, alerts, and records.',
//               ),
//             ),
//             const SizedBox(height: 24),
//             TextField(
//               controller: emailController,
//               decoration: InputDecoration(
//                 hintText: 'Email',
//                 prefixIcon: const Icon(Icons.email_outlined),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             TextField(
//               controller: passwordController,
//               obscureText: true,
//               decoration: InputDecoration(
//                 hintText: 'Password',
//                 prefixIcon: const Icon(Icons.lock_outline),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 24),
//             SizedBox(
//               width: double.infinity,
//               height: 54,
//               child: ElevatedButton.icon(
//                 onPressed: login,
//                 icon: const Icon(Icons.login),
//                 label: const Text('Login'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class UserDashboardScreen extends StatelessWidget {
//   const UserDashboardScreen({super.key});

//   Widget statCard(String title, String value, IconData icon) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, size: 28),
//             const SizedBox(height: 10),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Colors.black54),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget menuTile(String title, IconData icon) {
//     return Card(
//       child: ListTile(
//         leading: Icon(icon),
//         title: Text(title),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//         onTap: () {},
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('User Dashboard'),
//         actions: [
//           IconButton(
//             onPressed: () {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
//                 (route) => false,
//               );
//             },
//             icon: const Icon(Icons.logout),
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 statCard('Violations', '08', Icons.warning_amber_rounded),
//                 const SizedBox(width: 12),
//                 statCard('Trips', '03', Icons.route_outlined),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 statCard('Safety Score', '82%', Icons.shield_outlined),
//                 const SizedBox(width: 12),
//                 statCard('Alerts', '05', Icons.notifications_active_outlined),
//               ],
//             ),
//             const SizedBox(height: 20),
//             menuTile('Start Live Monitoring', Icons.videocam_outlined),
//             menuTile('Violation History', Icons.history),
//             menuTile('Alerts & Evidence', Icons.photo_library_outlined),
//             menuTile('Profile', Icons.person_outline),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class AdminDashboardScreen extends StatelessWidget {
//   const AdminDashboardScreen({super.key});

//   Widget topCard(String title, String value, IconData icon) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, size: 28),
//             const SizedBox(height: 10),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Colors.black54),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget recentViolationTile({
//     required String name,
//     required String type,
//     required String time,
//   }) {
//     return Card(
//       child: ListTile(
//         leading: const CircleAvatar(
//           child: Icon(Icons.person),
//         ),
//         title: Text(name),
//         subtitle: Text('$type • $time'),
//         trailing: PopupMenuButton<String>(
//           onSelected: (_) {},
//           itemBuilder: (context) => const [
//             PopupMenuItem(value: 'mark_wrong', child: Text('Mark as Wrong')),
//             PopupMenuItem(value: 'delete', child: Text('Delete')),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Admin Dashboard'),
//         actions: [
//           IconButton(
//             onPressed: () {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
//                 (route) => false,
//               );
//             },
//             icon: const Icon(Icons.logout),
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 topCard('Users', '12', Icons.groups_outlined),
//                 const SizedBox(width: 12),
//                 topCard('Violations', '27', Icons.warning_amber_rounded),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 topCard('Pending Reviews', '06', Icons.fact_check_outlined),
//                 const SizedBox(width: 12),
//                 topCard('Alerts Today', '09', Icons.notifications_active),
//               ],
//             ),
//             const SizedBox(height: 20),
//             const Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Recent Violations',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//             Expanded(
//               child: ListView(
//                 children: [
//                   recentViolationTile(
//                     name: 'Ali Raza',
//                     type: 'Phone Usage',
//                     time: '10:42 AM',
//                   ),
//                   recentViolationTile(
//                     name: 'Ayesha Khan',
//                     type: 'Head Turned Away',
//                     time: '11:05 AM',
//                   ),
//                   recentViolationTile(
//                     name: 'Usman Tariq',
//                     type: 'Distracted Driving',
//                     time: '11:31 AM',
//                   ),
//                   recentViolationTile(
//                     name: 'Hassan Ahmed',
//                     type: 'Phone Usage',
//                     time: '12:10 PM',
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';

import 'app.dart';
import 'core/services/session_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SessionManager.loadSession();
  runApp(const DriveGuardianApp());
}