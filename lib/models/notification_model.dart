import 'package:cloud_firestore/cloud_firestore.dart';

enum NotificationType {
  newRequest,
  statusUpdate,
  dueReminder,
  escalation,
  comment,
  engagement;

  String get displayName {
    switch (this) {
      case NotificationType.newRequest:
        return 'New Request';
      case NotificationType.statusUpdate:
        return 'Status Update';
      case NotificationType.dueReminder:
        return 'Due Reminder';
      case NotificationType.escalation:
        return 'Escalation';
      case NotificationType.comment:
        return 'New Comment';
      case NotificationType.engagement:
        return 'Engagement Reminder';
    }
  }
}

class NotificationModel {
  final String id;
  final String userId;
  final NotificationType type;
  final String title;
  final String message;
  final DateTime createdAt;
  final bool isRead;
  final String? requestId;
  final Map<String, dynamic>? data;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.message,
    required this.createdAt,
    this.isRead = false,
    this.requestId,
    this.data,
  });

  factory NotificationModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return NotificationModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      type: NotificationType.values.firstWhere(
        (e) => e.toString() == data['type'],
        orElse: () => NotificationType.engagement,
      ),
      title: data['title'] ?? '',
      message: data['message'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      isRead: data['isRead'] ?? false,
      requestId: data['requestId'],
      data: data['data'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'type': type.toString(),
      'title': title,
      'message': message,
      'createdAt': Timestamp.fromDate(createdAt),
      'isRead': isRead,
      'requestId': requestId,
      'data': data,
    };
  }
}
