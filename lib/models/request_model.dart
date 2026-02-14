import 'package:cloud_firestore/cloud_firestore.dart';
import 'request_status.dart';

class RequestModel {
  final String id;
  final String title;
  final String description;
  final RequestType type;
  final Priority priority;
  final RequestStatus status;
  final String submittedBy;
  final String submittedByName;
  final DateTime createdAt;
  final DateTime? dueDate;
  final String? assignedTo;
  final String? assignedToName;
  final List<Comment> comments;
  final List<StatusHistory> statusHistory;
  final String? resolutionNote;
  final DateTime? resolvedAt;
  final String? resolvedBy;
  final bool isEscalated;
  final String? escalationReason;

  RequestModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.priority,
    required this.status,
    required this.submittedBy,
    required this.submittedByName,
    required this.createdAt,
    this.dueDate,
    this.assignedTo,
    this.assignedToName,
    this.comments = const [],
    this.statusHistory = const [],
    this.resolutionNote,
    this.resolvedAt,
    this.resolvedBy,
    this.isEscalated = false,
    this.escalationReason,
  });

  factory RequestModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RequestModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      type: RequestType.values.firstWhere(
        (e) => e.toString() == data['type'],
        orElse: () => RequestType.suggestion,
      ),
      priority: Priority.values.firstWhere(
        (e) => e.toString() == data['priority'],
        orElse: () => Priority.medium,
      ),
      status: RequestStatus.values.firstWhere(
        (e) => e.toString() == data['status'],
        orElse: () => RequestStatus.pending,
      ),
      submittedBy: data['submittedBy'] ?? '',
      submittedByName: data['submittedByName'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      dueDate: data['dueDate'] != null
          ? (data['dueDate'] as Timestamp).toDate()
          : null,
      assignedTo: data['assignedTo'],
      assignedToName: data['assignedToName'],
      comments: (data['comments'] as List<dynamic>?)
              ?.map((e) => Comment.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
      statusHistory: (data['statusHistory'] as List<dynamic>?)
              ?.map((e) => StatusHistory.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
      resolutionNote: data['resolutionNote'],
      resolvedAt: data['resolvedAt'] != null
          ? (data['resolvedAt'] as Timestamp).toDate()
          : null,
      resolvedBy: data['resolvedBy'],
      isEscalated: data['isEscalated'] ?? false,
      escalationReason: data['escalationReason'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'type': type.toString(),
      'priority': priority.toString(),
      'status': status.toString(),
      'submittedBy': submittedBy,
      'submittedByName': submittedByName,
      'createdAt': Timestamp.fromDate(createdAt),
      'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
      'assignedTo': assignedTo,
      'assignedToName': assignedToName,
      'comments': comments.map((e) => e.toMap()).toList(),
      'statusHistory': statusHistory.map((e) => e.toMap()).toList(),
      'resolutionNote': resolutionNote,
      'resolvedAt': resolvedAt != null ? Timestamp.fromDate(resolvedAt!) : null,
      'resolvedBy': resolvedBy,
      'isEscalated': isEscalated,
      'escalationReason': escalationReason,
    };
  }

  bool get isOverdue {
    if (dueDate == null) return false;
    return DateTime.now().isAfter(dueDate!) &&
        status != RequestStatus.closed &&
        status != RequestStatus.directorApproved &&
        status != RequestStatus.directorRejected;
  }

  Duration? get timeRemaining {
    if (dueDate == null) return null;
    final diff = dueDate!.difference(DateTime.now());
    return diff.isNegative ? null : diff;
  }
}

class Comment {
  final String userId;
  final String userName;
  final String text;
  final DateTime timestamp;

  Comment({
    required this.userId,
    required this.userName,
    required this.text,
    required this.timestamp,
  });

  factory Comment.fromMap(Map<String, dynamic> map) {
    return Comment(
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      text: map['text'] ?? '',
      timestamp: (map['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'text': text,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }
}

class StatusHistory {
  final RequestStatus status;
  final String changedBy;
  final String changedByName;
  final DateTime timestamp;
  final String? note;

  StatusHistory({
    required this.status,
    required this.changedBy,
    required this.changedByName,
    required this.timestamp,
    this.note,
  });

  factory StatusHistory.fromMap(Map<String, dynamic> map) {
    return StatusHistory(
      status: RequestStatus.values.firstWhere(
        (e) => e.toString() == map['status'],
        orElse: () => RequestStatus.pending,
      ),
      changedBy: map['changedBy'] ?? '',
      changedByName: map['changedByName'] ?? '',
      timestamp: (map['timestamp'] as Timestamp).toDate(),
      note: map['note'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'status': status.toString(),
      'changedBy': changedBy,
      'changedByName': changedByName,
      'timestamp': Timestamp.fromDate(timestamp),
      'note': note,
    };
  }
}
