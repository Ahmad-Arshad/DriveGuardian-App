// import 'package:flutter/material.dart';

// import '../../../../core/models/backend_violation.dart';
// import '../../../../core/services/data_api_service.dart';
// import '../../../../core/services/session_manager.dart';
// import '../../../../shared/widgets/detail_row.dart';
// import '../../../../shared/widgets/status_chip.dart';

// class ViolationDetailScreen extends StatelessWidget {
//   final BackendViolation violation;

//   const ViolationDetailScreen({
//     super.key,
//     required this.violation,
//   });

//   StatusChip _buildStatusChip() {
//     switch (violation.status.toUpperCase()) {
//       case 'DETECTED':
//         return StatusChip.detected();
//       case 'UNDER_REVIEW':
//         return StatusChip.pending();
//       case 'REVIEWED':
//         return StatusChip.reviewed();
//       case 'MARKED_WRONG':
//         return StatusChip.markedWrong();
//       default:
//         return const StatusChip(
//           label: 'Unknown',
//           backgroundColor: Color(0xFFF3F4F6),
//           textColor: Color(0xFF6B7280),
//         );
//     }
//   }

//   Future<void> _markWrong(BuildContext context) async {
//     await DataApiService().markWrongViolation(violation.id);
//     if (!context.mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Violation marked wrong')),
//     );
//     Navigator.pop(context, true);
//   }

//   Future<void> _deleteViolation(BuildContext context) async {
//     await DataApiService().deleteViolation(violation.id);
//     if (!context.mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Violation deleted')),
//     );
//     Navigator.pop(context, true);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isAdmin = SessionManager.currentSession?.isAdmin ?? false;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Violation Details'),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Container(
//               height: 220,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade300,
//                 borderRadius: BorderRadius.circular(18),
//               ),
//               child: const Center(
//                 child: Icon(
//                   Icons.image_outlined,
//                   size: 64,
//                   color: Colors.black45,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     Row(
//                       children: [
//                         const Expanded(
//                           child: Text(
//                             'Violation Snapshot',
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                         _buildStatusChip(),
//                       ],
//                     ),
//                     const SizedBox(height: 16),
//                     DetailRow(
//                       label: 'User',
//                       value: violation.userName ?? '',
//                       icon: Icons.person_outline,
//                     ),
//                     DetailRow(
//                       label: 'Type',
//                       value: violation.type,
//                       icon: Icons.warning_amber_rounded,
//                     ),
//                     DetailRow(
//                       label: 'Date',
//                       value: violation.date,
//                       icon: Icons.calendar_today_outlined,
//                     ),
//                     DetailRow(
//                       label: 'Time',
//                       value: violation.time,
//                       icon: Icons.access_time_outlined,
//                     ),
//                     DetailRow(
//                       label: 'Location',
//                       value: violation.location,
//                       icon: Icons.location_on_outlined,
//                     ),
//                     DetailRow(
//                       label: 'Confidence',
//                       value: '${violation.confidence.toStringAsFixed(1)}%',
//                       icon: Icons.analytics_outlined,
//                     ),
//                     DetailRow(
//                       label: 'Alert Generated',
//                       value: violation.alertGenerated ? 'Yes' : 'No',
//                       icon: Icons.notifications_active_outlined,
//                     ),
//                     DetailRow(
//                       label: 'Notes',
//                       value: violation.notes,
//                       icon: Icons.notes_outlined,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             if (isAdmin) ...[
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       onPressed: () => _markWrong(context),
//                       icon: const Icon(Icons.flag_outlined),
//                       label: const Text('Mark Wrong'),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () => _deleteViolation(context),
//                       icon: const Icon(Icons.delete_outline),
//                       label: const Text('Delete'),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../../../../core/models/backend_violation.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../shared/widgets/detail_row.dart';
import '../../../../shared/widgets/status_chip.dart';

class ViolationDetailScreen extends StatelessWidget {
  final BackendViolation violation;

  const ViolationDetailScreen({
    super.key,
    required this.violation,
  });

  StatusChip _buildStatusChip() {
    switch (violation.status.toUpperCase()) {
      case 'DETECTED':
        return StatusChip.detected();
      case 'UNDER_REVIEW':
        return StatusChip.pending();
      case 'REVIEWED':
        return StatusChip.reviewed();
      case 'MARKED_WRONG':
        return StatusChip.markedWrong();
      default:
        return const StatusChip(
          label: 'Unknown',
          backgroundColor: Color(0xFFF3F4F6),
          textColor: Color(0xFF6B7280),
        );
    }
  }

  Color _confidenceColor(double confidence) {
    if (confidence >= 90) return Colors.green;
    if (confidence >= 75) return Colors.orange;
    return Colors.red;
  }

  Widget _confidenceBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _confidenceColor(violation.confidence).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '${violation.confidence.toStringAsFixed(1)}%',
        style: TextStyle(
          color: _confidenceColor(violation.confidence),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Future<void> _markWrong(BuildContext context) async {
    await DataApiService().markWrongViolation(violation.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Marked as wrong')),
    );
    Navigator.pop(context, true);
  }

  Future<void> _delete(BuildContext context) async {
    await DataApiService().deleteViolation(violation.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Violation deleted')),
    );
    Navigator.pop(context, true);
  }

  Widget _snapshotImage() {
    final url = violation.snapshotUrl;

    if (url.isEmpty) {
      return _placeholder();
    }

    if (url.startsWith('http')) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          url,
          height: 220,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _placeholder(),
        ),
      );
    }

    // fallback for local/demo images
    return _placeholder();
  }

  Widget _placeholder() {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Icon(Icons.image_outlined, size: 60, color: Colors.black45),
      ),
    );
  }

  Widget _statusTimeline() {
    final status = violation.status.toUpperCase();

    return Column(
      children: [
        _timelineTile('Detected', true),
        _timelineTile('Under Review', status != 'DETECTED'),
        _timelineTile('Reviewed', status == 'REVIEWED'),
        _timelineTile('Marked Wrong', status == 'MARKED_WRONG'),
      ],
    );
  }

  Widget _timelineTile(String label, bool active) {
    return Row(
      children: [
        Icon(
          active ? Icons.check_circle : Icons.radio_button_unchecked,
          size: 18,
          color: active ? Colors.green : Colors.grey,
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: TextStyle(
            color: active ? Colors.black : Colors.grey,
            fontWeight: active ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = SessionManager.currentSession?.isAdmin ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Violation Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _snapshotImage(),
            const SizedBox(height: 16),

            // HEADER CARD
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            violation.type,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        _buildStatusChip(),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 18),
                        const SizedBox(width: 6),
                        Expanded(child: Text(violation.location)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text('Confidence: '),
                        _confidenceBadge(),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // DETAILS
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    DetailRow(
                      label: 'User',
                      value: violation.userName ?? '',
                      icon: Icons.person_outline,
                    ),
                    DetailRow(
                      label: 'Date',
                      value: violation.date,
                      icon: Icons.calendar_today_outlined,
                    ),
                    DetailRow(
                      label: 'Time',
                      value: violation.time,
                      icon: Icons.access_time_outlined,
                    ),
                    DetailRow(
                      label: 'Notes',
                      value: violation.notes,
                      icon: Icons.notes_outlined,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // TIMELINE
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Status Timeline',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _statusTimeline(),
                  ],
                ),
              ),
            ),

            if (isAdmin) ...[
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _markWrong(context),
                      icon: const Icon(Icons.flag_outlined),
                      label: const Text('Mark Wrong'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _delete(context),
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Delete'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}