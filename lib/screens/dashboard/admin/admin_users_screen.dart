import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/demo_data.dart';
import '../../../state/auth_state.dart';
import '../../../state/profile_state.dart';

class AdminUsersScreen extends StatelessWidget {
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = context.watch<AuthState>().currentUser;
    final profile = context.watch<ProfileState>().profile;
    final users = {DemoData.defaultUser, profile, currentUser, DemoData.adminUser}
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: users.length,
        itemBuilder: (_, index) {
          final user = users[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(backgroundImage: NetworkImage(user.avatarUrl)),
              title: Text(user.name),
              subtitle: Text('${user.email} • ${user.role.name.toUpperCase()}'),
              trailing: IconButton(
                icon: const Icon(Icons.message_outlined),
                onPressed: () {},
              ),
            ),
          );
        },
      ),
    );
  }
}
