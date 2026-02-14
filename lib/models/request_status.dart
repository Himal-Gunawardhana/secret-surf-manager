enum RequestStatus {
  pending,
  underReview,
  managerApproved,
  managerRejected,
  chiefReviewing,
  chiefResolved,
  escalatedToDirector,
  directorApproved,
  directorRejected,
  closed;

  String get displayName {
    switch (this) {
      case RequestStatus.pending:
        return 'Pending';
      case RequestStatus.underReview:
        return 'Under Review';
      case RequestStatus.managerApproved:
        return 'Manager Approved';
      case RequestStatus.managerRejected:
        return 'Manager Rejected';
      case RequestStatus.chiefReviewing:
        return 'Chief Reviewing';
      case RequestStatus.chiefResolved:
        return 'Chief Resolved';
      case RequestStatus.escalatedToDirector:
        return 'Escalated to Director';
      case RequestStatus.directorApproved:
        return 'Director Approved';
      case RequestStatus.directorRejected:
        return 'Director Rejected';
      case RequestStatus.closed:
        return 'Closed';
    }
  }
}

enum RequestType {
  suggestion,
  concern,
  issue,
  decision,
  escalation;

  String get displayName {
    switch (this) {
      case RequestType.suggestion:
        return 'Suggestion';
      case RequestType.concern:
        return 'Concern';
      case RequestType.issue:
        return 'Issue';
      case RequestType.decision:
        return 'Decision Required';
      case RequestType.escalation:
        return 'Escalation';
    }
  }
}

enum Priority {
  low,
  medium,
  high,
  critical;

  String get displayName {
    switch (this) {
      case Priority.low:
        return 'Low';
      case Priority.medium:
        return 'Medium';
      case Priority.high:
        return 'High';
      case Priority.critical:
        return 'Critical';
    }
  }
}
