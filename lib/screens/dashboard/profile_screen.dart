import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../state/auth_state.dart';
import '../../state/profile_state.dart';
import '../../widgets/document_tile.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/profile_avatar_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _email;
  late String _phone;

  @override
  void initState() {
    final profile = context.read<ProfileState>().profile;
    _name = profile.name;
    _email = profile.email;
    _phone = profile.phone;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final profileState = context.watch<ProfileState>();
    final profile = profileState.profile;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundImage: NetworkImage(profile.avatarUrl),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profile.name,
                        style: Theme.of(context).textTheme.titleMedium),
                    Text(profile.email),
                    const SizedBox(height: 4),
                    Text(profile.role == UserRole.admin ? 'Admin' : 'User'),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _showAvatarPicker(context, profile),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Profile details',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  initialValue: profile.name,
                  decoration: const InputDecoration(labelText: 'Full name'),
                  onSaved: (value) => _name = value ?? profile.name,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: profile.email,
                  decoration: const InputDecoration(labelText: 'Email'),
                  onSaved: (value) => _email = value ?? profile.email,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: profile.phone,
                  decoration: const InputDecoration(labelText: 'Phone'),
                  onSaved: (value) => _phone = value ?? profile.phone,
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: 'Save changes',
                  onPressed: () {
                    _formKey.currentState!.save();
                    final updated = profile.copyWith(
                      name: _name,
                      email: _email,
                      phone: _phone,
                    );
                    profileState.updateProfile(updated);
                    context.read<AuthState>().updateProfile(updated);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Documents',
                  style: Theme.of(context).textTheme.titleMedium),
              TextButton(
                onPressed: () => _addDocument(context),
                child: const Text('Add document'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...profile.documents.map((doc) => DocumentTile(document: doc)),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Logout',
            onPressed: () => context.read<AuthState>().logout(),
          ),
        ],
      ),
    );
  }

  void _showAvatarPicker(BuildContext context, UserProfile profile) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select avatar',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 16),
              ProfileAvatarPicker(
                selected: profile.avatarUrl,
                onSelected: (avatar) {
                  final updated = profile.copyWith(avatarUrl: avatar);
                  context.read<ProfileState>().updateProfile(updated);
                  context.read<AuthState>().updateProfile(updated);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _addDocument(BuildContext context) {
    final titleController = TextEditingController();
    final typeController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add document'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Document title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: typeController,
              decoration: const InputDecoration(labelText: 'Document type'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (titleController.text.trim().isEmpty) return;
              final doc = UserDocument(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: titleController.text.trim(),
                type: typeController.text.trim().isEmpty
                    ? 'Other'
                    : typeController.text.trim(),
                uploadedAt: DateTime.now(),
              );
              context.read<ProfileState>().addDocument(doc);
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
