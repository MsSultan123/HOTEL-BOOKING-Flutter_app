import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/notification_item.dart';

class NotificationTile extends StatelessWidget {
  final NotificationItem notification;
  final VoidCallback? onMarkRead;

  const NotificationTile({
    super.key,
    required this.notification,
    this.onMarkRead,
  });

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('MMM d').format(notification.createdAt);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: notification.isRead
              ? Colors.grey.shade200
              : Theme.of(context).colorScheme.primary,
          child: Icon(
            notification.isRead ? Icons.notifications_none : Icons.notifications,
            color: notification.isRead ? Colors.black54 : Colors.white,
          ),
        ),
        title: Text(notification.title),
        subtitle: Text(notification.body),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(date),
            if (!notification.isRead)
              TextButton(
                onPressed: onMarkRead,
                child: const Text('Mark read'),
              ),
          ],
        ),
      ),
    );
  }
}
