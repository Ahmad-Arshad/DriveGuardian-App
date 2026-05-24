enum ViolationType {
  sleeping,
  texting,
  calling,
  smoking,
  eating,
  lookingBack,
}

enum ViolationStatus {
  detected,
  underReview,
  reviewed,
  markedWrong,
  deleted,
}

class Violation {
  final String id;
  final String userId;
  final String userName;
  final ViolationType type;
  final ViolationStatus status;
  final String date;
  final String time;
  final String location;
  final String snapshotUrl;
  final double confidence;
  final String tripId;
  final String notes;
  final bool isAlertGenerated;

  const Violation({
    required this.id,
    required this.userId,
    required this.userName,
    required this.type,
    required this.status,
    required this.date,
    required this.time,
    required this.location,
    required this.snapshotUrl,
    required this.confidence,
    required this.tripId,
    required this.notes,
    required this.isAlertGenerated,
  });

  String get typeLabel {
    switch (type) {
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
      case ViolationStatus.detected:
        return 'Detected';
      case ViolationStatus.underReview:
        return 'Under Review';
      case ViolationStatus.reviewed:
        return 'Reviewed';
      case ViolationStatus.markedWrong:
        return 'Marked Wrong';
      case ViolationStatus.deleted:
        return 'Deleted';
    }
  }

  Violation copyWith({
    String? id,
    String? userId,
    String? userName,
    ViolationType? type,
    ViolationStatus? status,
    String? date,
    String? time,
    String? location,
    String? snapshotUrl,
    double? confidence,
    String? tripId,
    String? notes,
    bool? isAlertGenerated,
  }) {
    return Violation(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      type: type ?? this.type,
      status: status ?? this.status,
      date: date ?? this.date,
      time: time ?? this.time,
      location: location ?? this.location,
      snapshotUrl: snapshotUrl ?? this.snapshotUrl,
      confidence: confidence ?? this.confidence,
      tripId: tripId ?? this.tripId,
      notes: notes ?? this.notes,
      isAlertGenerated: isAlertGenerated ?? this.isAlertGenerated,
    );
  }
}