import 'package:flutter/material.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('© 2026 AuraStay Hotels'),
          Row(
            children: [
              TextButton(onPressed: () {}, child: const Text('Privacy')),
              TextButton(onPressed: () {}, child: const Text('Terms')),
              TextButton(onPressed: () {}, child: const Text('Support')),
            ],
          ),
        ],
      ),
    );
  }
}
