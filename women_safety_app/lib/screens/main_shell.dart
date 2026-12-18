import 'package:flutter/material.dart';

import '../app_colors.dart';
import 'home_screen.dart';
import 'placeholder_screen.dart';

/// Root screen with the 5-tab bottom navigation bar.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _tabs = [
    (Icons.home_rounded, 'Home'),
    (Icons.person_rounded, 'Girl Profile'),
    (Icons.groups_rounded, 'Family'),
    (Icons.shield_rounded, 'Police'),
    (Icons.workspace_premium_rounded, 'Paid'),
  ];

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onNavigate: _goTo),
      const PlaceholderScreen(title: 'Girl Profile', icon: Icons.person_rounded),
      const PlaceholderScreen(title: 'Family', icon: Icons.groups_rounded),
      const PlaceholderScreen(title: 'Police', icon: Icons.local_police_rounded),
      const PlaceholderScreen(title: 'Paid Plan', icon: Icons.workspace_premium_rounded),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: List.generate(_tabs.length, (i) {
              final (icon, label) = _tabs[i];
              final selected = i == _index;
              final color = selected ? AppColors.primary : const Color(0xFF8E7FA6);
              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _goTo(i),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, color: color, size: 28),
                      const SizedBox(height: 4),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: color,
                          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: 3,
                        width: selected ? 32 : 0,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
