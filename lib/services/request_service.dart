import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/request_model.dart';
import '../models/request_status.dart';
import '../models/user_role.dart';

class RequestService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  // Create a new request
  Future<String> createRequest({
    required String title,
    required String description,
    required RequestType type,
    required Priority priority,
    required String submittedBy,
    required String submittedByName,
  }) async {
    try {
      final requestId = _uuid.v4();
      final now = DateTime.now();
      
      // Calculate due date based on type
      DateTime dueDate;
      if (type == RequestType.escalation) {
        dueDate = now.add(const Duration(days: 3)); // Directors have 3 days
      } else {
        dueDate = now.add(const Duration(days: 7)); // Chiefs have 1 week
      }

      final request = RequestModel(
        id: requestId,
        title: title,
        description: description,
        type: type,
        priority: priority,
        status: RequestStatus.pending,
        submittedBy: submittedBy,
        submittedByName: submittedByName,
        createdAt: now,
        dueDate: dueDate,
        statusHistory: [
          StatusHistory(
            status: RequestStatus.pending,
            changedBy: submittedBy,
            changedByName: submittedByName,
            timestamp: now,
          ),
        ],
      );

      await _firestore
          .collection('requests')
          .doc(requestId)
          .set(request.toMap());

      return requestId;
    } catch (e) {
      rethrow;
    }
  }

  // Get requests stream
  Stream<List<RequestModel>> getRequestsStream({
    UserRole? role,
    String? userId,
    RequestStatus? status,
  }) {
    Query query = _firestore.collection('requests');

    if (status != null) {
      query = query.where('status', isEqualTo: status.toString());
    }

    if (role == UserRole.user && userId != null) {
      query = query.where('submittedBy', isEqualTo: userId);
    }

    return query
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => RequestModel.fromFirestore(doc))
            .toList());
  }

  // Get single request
  Future<RequestModel?> getRequest(String requestId) async {
    try {
      final doc = await _firestore.collection('requests').doc(requestId).get();
      if (doc.exists) {
        return RequestModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Update request status
  Future<void> updateStatus({
    required String requestId,
    required RequestStatus newStatus,
    required String userId,
    required String userName,
    String? note,
    String? assignedTo,
    String? assignedToName,
  }) async {
    try {
      final request = await getRequest(requestId);
      if (request == null) return;

      final history = [...request.statusHistory];
      history.add(StatusHistory(
        status: newStatus,
        changedBy: userId,
        changedByName: userName,
        timestamp: DateTime.now(),
        note: note,
      ));

      final updates = <String, dynamic>{
        'status': newStatus.toString(),
        'statusHistory': history.map((e) => e.toMap()).toList(),
      };

      if (assignedTo != null) {
        updates['assignedTo'] = assignedTo;
        updates['assignedToName'] = assignedToName;
      }

      await _firestore.collection('requests').doc(requestId).update(updates);
    } catch (e) {
      rethrow;
    }
  }

  // Add comment to request
  Future<void> addComment({
    required String requestId,
    required String userId,
    required String userName,
    required String text,
  }) async {
    try {
      final request = await getRequest(requestId);
      if (request == null) return;

      final comments = [...request.comments];
      comments.add(Comment(
        userId: userId,
        userName: userName,
        text: text,
        timestamp: DateTime.now(),
      ));

      await _firestore.collection('requests').doc(requestId).update({
        'comments': comments.map((e) => e.toMap()).toList(),
      });
    } catch (e) {
      rethrow;
    }
  }

  // Escalate to director
  Future<void> escalateToDirector({
    required String requestId,
    required String userId,
    required String userName,
    required String reason,
  }) async {
    try {
      final now = DateTime.now();
      final dueDate = now.add(const Duration(days: 3));

      await updateStatus(
        requestId: requestId,
        newStatus: RequestStatus.escalatedToDirector,
        userId: userId,
        userName: userName,
        note: reason,
      );

      await _firestore.collection('requests').doc(requestId).update({
        'isEscalated': true,
        'escalationReason': reason,
        'dueDate': Timestamp.fromDate(dueDate),
      });
    } catch (e) {
      rethrow;
    }
  }

  // Resolve request
  Future<void> resolveRequest({
    required String requestId,
    required String userId,
    required String userName,
    required String resolutionNote,
    required RequestStatus finalStatus,
  }) async {
    try {
      await updateStatus(
        requestId: requestId,
        newStatus: finalStatus,
        userId: userId,
        userName: userName,
        note: resolutionNote,
      );

      await _firestore.collection('requests').doc(requestId).update({
        'resolutionNote': resolutionNote,
        'resolvedAt': Timestamp.fromDate(DateTime.now()),
        'resolvedBy': userId,
      });
    } catch (e) {
      rethrow;
    }
  }

  // Get analytics data
  Future<Map<String, dynamic>> getAnalytics({
    UserRole? role,
    String? userId,
  }) async {
    try {
      Query query = _firestore.collection('requests');

      if (role == UserRole.user && userId != null) {
        query = query.where('submittedBy', isEqualTo: userId);
      }

      final snapshot = await query.get();
      final requests = snapshot.docs
          .map((doc) => RequestModel.fromFirestore(doc))
          .toList();

      final total = requests.length;
      final pending = requests
          .where((r) => r.status == RequestStatus.pending)
          .length;
      final inProgress = requests
          .where((r) =>
              r.status != RequestStatus.pending &&
              r.status != RequestStatus.closed)
          .length;
      final closed = requests
          .where((r) => r.status == RequestStatus.closed)
          .length;
      final overdue = requests.where((r) => r.isOverdue).length;

      return {
        'total': total,
        'pending': pending,
        'inProgress': inProgress,
        'closed': closed,
        'overdue': overdue,
        'avgResolutionTime': _calculateAvgResolutionTime(requests),
      };
    } catch (e) {
      rethrow;
    }
  }

  Duration _calculateAvgResolutionTime(List<RequestModel> requests) {
    final resolved = requests
        .where((r) => r.resolvedAt != null)
        .toList();

    if (resolved.isEmpty) return Duration.zero;

    final totalSeconds = resolved.fold<int>(
      0,
      (sum, r) => sum + r.resolvedAt!.difference(r.createdAt).inSeconds,
    );

    return Duration(seconds: totalSeconds ~/ resolved.length);
  }
}
