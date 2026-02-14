import 'package:flutter/foundation.dart';
import '../models/request_model.dart';
import '../models/request_status.dart';
import '../models/user_role.dart';
import '../services/request_service.dart';

class RequestProvider with ChangeNotifier {
  final RequestService _requestService = RequestService();
  
  List<RequestModel> _requests = [];
  bool _isLoading = false;
  String? _errorMessage;
  Map<String, dynamic>? _analytics;

  List<RequestModel> get requests => _requests;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic>? get analytics => _analytics;

  // Create request
  Future<bool> createRequest({
    required String title,
    required String description,
    required RequestType type,
    required Priority priority,
    required String submittedBy,
    required String submittedByName,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _requestService.createRequest(
        title: title,
        description: description,
        type: type,
        priority: priority,
        submittedBy: submittedBy,
        submittedByName: submittedByName,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Listen to requests
  void listenToRequests({
    UserRole? role,
    String? userId,
    RequestStatus? status,
  }) {
    _requestService
        .getRequestsStream(role: role, userId: userId, status: status)
        .listen((requests) {
      _requests = requests;
      notifyListeners();
    });
  }

  // Update status
  Future<bool> updateStatus({
    required String requestId,
    required RequestStatus newStatus,
    required String userId,
    required String userName,
    String? note,
    String? assignedTo,
    String? assignedToName,
  }) async {
    try {
      await _requestService.updateStatus(
        requestId: requestId,
        newStatus: newStatus,
        userId: userId,
        userName: userName,
        note: note,
        assignedTo: assignedTo,
        assignedToName: assignedToName,
      );
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Add comment
  Future<bool> addComment({
    required String requestId,
    required String userId,
    required String userName,
    required String text,
  }) async {
    try {
      await _requestService.addComment(
        requestId: requestId,
        userId: userId,
        userName: userName,
        text: text,
      );
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Escalate to director
  Future<bool> escalateToDirector({
    required String requestId,
    required String userId,
    required String userName,
    required String reason,
  }) async {
    try {
      await _requestService.escalateToDirector(
        requestId: requestId,
        userId: userId,
        userName: userName,
        reason: reason,
      );
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Resolve request
  Future<bool> resolveRequest({
    required String requestId,
    required String userId,
    required String userName,
    required String resolutionNote,
    required RequestStatus finalStatus,
  }) async {
    try {
      await _requestService.resolveRequest(
        requestId: requestId,
        userId: userId,
        userName: userName,
        resolutionNote: resolutionNote,
        finalStatus: finalStatus,
      );
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Load analytics
  Future<void> loadAnalytics({
    UserRole? role,
    String? userId,
  }) async {
    try {
      _analytics = await _requestService.getAnalytics(
        role: role,
        userId: userId,
      );
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
