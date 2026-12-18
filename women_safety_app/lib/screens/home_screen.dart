import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../widgets/header.dart';
import '../widgets/hub_card.dart';
import '../widgets/premium_banner.dart';
import '../widgets/profile_card.dart';
import '../widgets/sos_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});

  /// Switches the bottom-nav tab (1 = Profile, 2 = Family, 3 = Police, 4 = Paid).
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final hubs = [
      HubCard(
        icon: Icons.person_rounded,
        title: 'My Profile',
        subtitle: 'Manage Your Information',
        color: AppColors.primary,
        background: AppColors.primaryLight,
        onTap: () => onNavigate(1),
      ),
      HubCard(
        icon: Icons.groups_rounded,
        title: 'Family',
        subtitle: 'Add & Manage Trusted Family',
        color: AppColors.blue,
        background: AppColors.blueLight,
        onTap: () => onNavigate(2),
      ),
      HubCard(
        icon: Icons.local_police_rounded,
        title: 'Police',
        subtitle: 'Get Police Assistance',
        color: AppColors.green,
        background: AppColors.greenLight,
        onTap: () => onNavigate(3),
      ),
      HubCard(
        icon: Icons.workspace_premium_rounded,
        title: 'Paid Plan',
        subtitle: 'Unlock Premium Features',
        color: AppColors.gold,
        background: AppColors.goldLight,
        onTap: () => onNavigate(4),
      ),
    ];

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          const AppHeader(notificationCount: 2),
          const SizedBox(height: 20),
          const _Greeting(name: 'Priya'),
          const SizedBox(height: 16),
          ProfileCard(
            name: 'Priya Sharma',
            onTap: () => onNavigate(1),
          ),
          const SizedBox(height: 16),
          SosCard(
            onSosPressed: () => _confirmSos(context),
          ),
          const SizedBox(height: 24),
          _SectionTitle(onMore: () {}),
          const SizedBox(height: 12),
          // 4 hubs arranged as 2 rows x 2 columns.
          _HubGrid(children: hubs),
          const SizedBox(height: 16),
          PremiumBanner(onTap: () => onNavigate(4)),
        ],
      ),
    );
  }

  void _confirmSos(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Send SOS alert?'),
        content: const Text(
          'Your live location will be shared with your trusted family and nearby police.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.sosRed),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('SOS alert sent')),
              );
            },
            child: const Text('Send SOS'),
          ),
        ],
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
            children: [
              const TextSpan(text: 'Hello, '),
              TextSpan(
                text: name,
                style: const TextStyle(color: AppColors.primary),
              ),
              const TextSpan(text: ' 👋'),
            ],
          ),
        ),
        const Text(
          'Your Safety, Our Priority',
          style: TextStyle(fontSize: 16, color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.onMore});

  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star_rounded, color: AppColors.primary, size: 26),
        const SizedBox(width: 8),
        const Expanded(
          child: Text(
            'Explore Services',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
        ),
        TextButton.icon(
          onPressed: onMore,
          iconAlignment: IconAlignment.end,
          icon: const Icon(Icons.arrow_forward_rounded, size: 18),
          label: const Text('More'),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),
      ],
    );
  }
}

/// Lays out hub cards two per row; cards in the same row share the same height.
class _HubGrid extends StatelessWidget {
  const _HubGrid({required this.children});

  final List<Widget> children;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += 2) {
      if (rows.isNotEmpty) rows.add(const SizedBox(height: _gap));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: children[i]),
              const SizedBox(width: _gap),
              Expanded(
                child: i + 1 < children.length ? children[i + 1] : const SizedBox(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}
