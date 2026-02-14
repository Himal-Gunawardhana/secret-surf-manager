import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/notification_model.dart';

class NotificationService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  // Create notification
  Future<void> createNotification({
    required String userId,
    required NotificationType type,
    required String title,
    required String message,
    String? requestId,
    Map<String, dynamic>? data,
  }) async {
    try {
      final notificationId = _uuid.v4();
      final notification = NotificationModel(
        id: notificationId,
        userId: userId,
        type: type,
        title: title,
        message: message,
        createdAt: DateTime.now(),
        requestId: requestId,
        data: data,
      );

      await _firestore
          .collection('notifications')
          .doc(notificationId)
          .set(notification.toMap());
    } catch (e) {
      rethrow;
    }
  }

  // Get notifications stream
  Stream<List<NotificationModel>> getNotificationsStream(String userId) {
    return _firestore
        .collection('notifications')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => NotificationModel.fromFirestore(doc))
            .toList());
  }

  // Mark as read
  Future<void> markAsRead(String notificationId) async {
    try {
      await _firestore
          .collection('notifications')
          .doc(notificationId)
          .update({'isRead': true});
    } catch (e) {
      rethrow;
    }
  }

  // Mark all as read
  Future<void> markAllAsRead(String userId) async {
    try {
      final batch = _firestore.batch();
      final snapshot = await _firestore
          .collection('notifications')
          .where('userId', isEqualTo: userId)
          .where('isRead', isEqualTo: false)
          .get();

      for (final doc in snapshot.docs) {
        batch.update(doc.reference, {'isRead': true});
      }

      await batch.commit();
    } catch (e) {
      rethrow;
    }
  }

  // Get unread count
  Stream<int> getUnreadCountStream(String userId) {
    return _firestore
        .collection('notifications')
        .where('userId', isEqualTo: userId)
        .where('isRead', isEqualTo: false)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  // Send due date reminder
  Future<void> sendDueReminder({
    required String userId,
    required String requestId,
    required String requestTitle,
  }) async {
    await createNotification(
      userId: userId,
      type: NotificationType.dueReminder,
      title: 'Due Date Reminder',
      message: 'Request "$requestTitle" is due soon. Please take action.',
      requestId: requestId,
    );
  }

  // Send engagement reminder
  Future<void> sendEngagementReminder({
    required String userId,
    required String message,
  }) async {
    await createNotification(
      userId: userId,
      type: NotificationType.engagement,
      title: 'Engagement Reminder',
      message: message,
    );
  }
}
