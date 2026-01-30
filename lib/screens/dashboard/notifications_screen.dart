import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/notification_state.dart';
import '../../widgets/notification_tile.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<NotificationState>();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Notifications',
                  style: Theme.of(context).textTheme.titleMedium),
              TextButton(
                onPressed: state.markAllRead,
                child: const Text('Mark all read'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: state.notifications
                .map(
                  (notification) => NotificationTile(
                    notification: notification,
                    onMarkRead: () => state.markRead(notification.id),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
