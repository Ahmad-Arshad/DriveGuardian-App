import 'violation.dart';

enum AlertStatus {
  newAlert,
  acknowledged,
  resolved,
}

class AppAlert {
  final String id;
  final String userId;
  final String userName;
  final String violationId;
  final ViolationType violationType;
  final String date;
  final String time;
  final String location;
  final String snapshotUrl;
  final AlertStatus status;
  final String message;

  const AppAlert({
    required this.id,
    required this.userId,
    required this.userName,
    required this.violationId,
    required this.violationType,
    required this.date,
    required this.time,
    required this.location,
    required this.snapshotUrl,
    required this.status,
    required this.message,
  });

  String get violationTypeLabel {
    switch (violationType) {
      case ViolationType.sleeping:
        return 'Sleeping';
      case ViolationType.texting:
        return 'Texting';
      case ViolationType.calling:
        return 'Calling';
      case ViolationType.smoking:
        return 'Smoking';
      case ViolationType.eating:
        return 'Eating';
      case ViolationType.lookingBack:
        return 'Looking Back';
    }
  }

  String get statusLabel {
    switch (status) {
      case AlertStatus.newAlert:
        return 'New';
      case AlertStatus.acknowledged:
        return 'Acknowledged';
      case AlertStatus.resolved:
        return 'Resolved';
    }
  }
}