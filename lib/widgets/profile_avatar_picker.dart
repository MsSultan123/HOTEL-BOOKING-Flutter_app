import 'package:flutter/material.dart';

class ProfileAvatarPicker extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const ProfileAvatarPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  static const avatars = [
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1544723795-3fb6469f5b39?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=600&q=80',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: avatars
          .map(
            (avatar) => GestureDetector(
              onTap: () => onSelected(avatar),
              child: CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(avatar),
                child: selected == avatar
                    ? Container(
                        decoration: const BoxDecoration(
                          color: Colors.black45,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check, color: Colors.white),
                      )
                    : null,
              ),
            ),
          )
          .toList(),
    );
  }
}
