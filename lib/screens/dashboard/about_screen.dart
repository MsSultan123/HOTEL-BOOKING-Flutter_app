import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About AuraStay', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(
            "AuraStay is a premium hospitality platform delivering curated hotel experiences, end-to-end booking, secure payments, and personalized concierge services.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          const Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _FeatureCard(
                  title: '24/7 Concierge', icon: Icons.support_agent_outlined),
              _FeatureCard(title: 'Secure Payments', icon: Icons.lock_outline),
              _FeatureCard(
                  title: 'Verified Stays', icon: Icons.verified_outlined),
              _FeatureCard(
                  title: 'Global Locations', icon: Icons.public_outlined),
            ],
          ),
          const SizedBox(height: 24),
          Text('Our Mission', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            "We craft exceptional stays with modern design, transparent pricing, and real-time support for guests and hotel partners.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const _FeatureCard({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 32),
            const SizedBox(height: 8),
            Text(title),
          ],
        ),
      ),
    );
  }
}
