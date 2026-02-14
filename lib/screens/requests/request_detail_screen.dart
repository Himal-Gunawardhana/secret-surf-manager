import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../providers/auth_provider.dart';
import '../../providers/request_provider.dart';
import '../../models/request_model.dart';
import '../../models/request_status.dart';
import '../../models/user_role.dart';

class RequestDetailScreen extends StatefulWidget {
  final RequestModel request;

  const RequestDetailScreen({super.key, required this.request});

  @override
  State<RequestDetailScreen> createState() => _RequestDetailScreenState();
}

class _RequestDetailScreenState extends State<RequestDetailScreen> {
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _addComment() async {
    if (_commentController.text.trim().isEmpty) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final requestProvider = Provider.of<RequestProvider>(context, listen: false);
    final user = authProvider.currentUser!;

    final success = await requestProvider.addComment(
      requestId: widget.request.id,
      userId: user.id,
      userName: user.name,
      text: _commentController.text.trim(),
    );

    if (success) {
      _commentController.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Comment added')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Details'),
        actions: [
          if (_canTakeAction(user.role))
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () => _showActionsMenu(context, user.role),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildStatusInfo(),
            const SizedBox(height: 16),
            _buildDescription(),
            const SizedBox(height: 16),
            _buildTimeline(),
            const SizedBox(height: 16),
            _buildComments(),
            const SizedBox(height: 16),
            _buildCommentInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.request.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  label: Text(widget.request.type.displayName),
                  avatar: const Icon(Icons.category_outlined, size: 16),
                ),
                Chip(
                  label: Text(widget.request.priority.displayName),
                  backgroundColor: _getPriorityColor().withOpacity(0.2),
                ),
                Chip(
                  label: Text(widget.request.status.displayName),
                  backgroundColor: _getStatusColor().withOpacity(0.2),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildInfoRow(
              Icons.person_outlined,
              'Submitted By',
              widget.request.submittedByName,
            ),
            const Divider(),
            _buildInfoRow(
              Icons.calendar_today_outlined,
              'Created',
              DateFormat.yMMMd().add_jm().format(widget.request.createdAt),
            ),
            if (widget.request.dueDate != null) ...[
              const Divider(),
              _buildInfoRow(
                Icons.alarm_outlined,
                'Due Date',
                DateFormat.yMMMd().add_jm().format(widget.request.dueDate!),
                trailing: widget.request.isOverdue
                    ? const Icon(Icons.warning, color: Colors.red, size: 20)
                    : null,
              ),
            ],
            if (widget.request.assignedToName != null) ...[
              const Divider(),
              _buildInfoRow(
                Icons.assignment_ind_outlined,
                'Assigned To',
                widget.request.assignedToName!,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Description',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(widget.request.description),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline() {
    if (widget.request.statusHistory.isEmpty) return const SizedBox();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Status History',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...widget.request.statusHistory.map((history) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      margin: const EdgeInsets.only(top: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            history.status.displayName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'by ${history.changedByName}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          if (history.note != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              history.note!,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                          Text(
                            timeago.format(history.timestamp),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildComments() {
    if (widget.request.comments.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Text(
              'No comments yet',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Comments',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...widget.request.comments.map((comment) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          child: Text(comment.userName[0].toUpperCase()),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                comment.userName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                timeago.format(comment.timestamp),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(comment.text),
                    const Divider(),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildCommentInput() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _commentController,
                decoration: const InputDecoration(
                  hintText: 'Add a comment...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: _addComment,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, {Widget? trailing}) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[600],
          ),
        ),
        Expanded(child: Text(value)),
        if (trailing != null) trailing,
      ],
    );
  }

  Color _getPriorityColor() {
    switch (widget.request.priority) {
      case Priority.low:
        return Colors.green;
      case Priority.medium:
        return Colors.orange;
      case Priority.high:
        return Colors.red;
      case Priority.critical:
        return Colors.purple;
    }
  }

  Color _getStatusColor() {
    switch (widget.request.status) {
      case RequestStatus.pending:
        return Colors.grey;
      case RequestStatus.underReview:
      case RequestStatus.chiefReviewing:
        return Colors.blue;
      case RequestStatus.managerApproved:
      case RequestStatus.directorApproved:
        return Colors.green;
      case RequestStatus.managerRejected:
      case RequestStatus.directorRejected:
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  bool _canTakeAction(UserRole role) {
    return role != UserRole.user;
  }

  void _showActionsMenu(BuildContext context, UserRole role) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (role == UserRole.manager) ...[
              ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: const Text('Approve'),
                onTap: () => _handleAction(RequestStatus.managerApproved),
              ),
              ListTile(
                leading: const Icon(Icons.cancel, color: Colors.red),
                title: const Text('Reject'),
                onTap: () => _handleAction(RequestStatus.managerRejected),
              ),
            ],
            if (role == UserRole.chief) ...[
              ListTile(
                leading: const Icon(Icons.flag, color: Colors.blue),
                title: const Text('Start Review'),
                onTap: () => _handleAction(RequestStatus.chiefReviewing),
              ),
              ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: const Text('Resolve'),
                onTap: () => _handleAction(RequestStatus.chiefResolved),
              ),
              ListTile(
                leading: const Icon(Icons.arrow_upward, color: Colors.purple),
                title: const Text('Escalate to Director'),
                onTap: () => _handleEscalation(),
              ),
            ],
            if (role == UserRole.director) ...[
              ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: const Text('Approve'),
                onTap: () => _handleAction(RequestStatus.directorApproved),
              ),
              ListTile(
                leading: const Icon(Icons.cancel, color: Colors.red),
                title: const Text('Reject'),
                onTap: () => _handleAction(RequestStatus.directorRejected),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _handleAction(RequestStatus newStatus) async {
    Navigator.pop(context);

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final requestProvider = Provider.of<RequestProvider>(context, listen: false);
    final user = authProvider.currentUser!;

    final success = await requestProvider.updateStatus(
      requestId: widget.request.id,
      newStatus: newStatus,
      userId: user.id,
      userName: user.name,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'Status updated' : 'Failed to update status'),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
      if (success) Navigator.pop(context);
    }
  }

  Future<void> _handleEscalation() async {
    Navigator.pop(context);

    final reasonController = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Escalate to Director'),
        content: TextField(
          controller: reasonController,
          decoration: const InputDecoration(
            labelText: 'Reason for escalation',
            border: OutlineInputBorder(),
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, reasonController.text),
            child: const Text('Escalate'),
          ),
        ],
      ),
    );

    if (reason == null || reason.isEmpty) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final requestProvider = Provider.of<RequestProvider>(context, listen: false);
    final user = authProvider.currentUser!;

    final success = await requestProvider.escalateToDirector(
      requestId: widget.request.id,
      userId: user.id,
      userName: user.name,
      reason: reason,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'Request escalated' : 'Failed to escalate'),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
      if (success) Navigator.pop(context);
    }
  }
}
