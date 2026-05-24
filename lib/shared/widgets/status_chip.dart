import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const StatusChip({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });

  factory StatusChip.active() {
    return const StatusChip(
      label: 'Active',
      backgroundColor: Color(0xFFE6F7EA),
      textColor: Color(0xFF137333),
    );
  }

  factory StatusChip.inactive() {
    return const StatusChip(
      label: 'Inactive',
      backgroundColor: Color(0xFFF3F4F6),
      textColor: Color(0xFF6B7280),
    );
  }

  factory StatusChip.pending() {
    return const StatusChip(
      label: 'Pending',
      backgroundColor: Color(0xFFFFF7D6),
      textColor: Color(0xFF946200),
    );
  }

  factory StatusChip.reviewed() {
    return const StatusChip(
      label: 'Reviewed',
      backgroundColor: Color(0xFFE6F1FF),
      textColor: Color(0xFF1565C0),
    );
  }

  factory StatusChip.detected() {
    return const StatusChip(
      label: 'Detected',
      backgroundColor: Color(0xFFFFE5E5),
      textColor: Color(0xFFC62828),
    );
  }

  factory StatusChip.markedWrong() {
    return const StatusChip(
      label: 'Marked Wrong',
      backgroundColor: Color(0xFFF3F4F6),
      textColor: Color(0xFF4B5563),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}