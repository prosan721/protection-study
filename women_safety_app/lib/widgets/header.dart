import 'package:flutter/material.dart';

import '../app_colors.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key, this.notificationCount = 0, this.onBellTap});

  final int notificationCount;
  final VoidCallback? onBellTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.shield_outlined, color: AppColors.primary, size: 52),
        Container(
          width: 1.5,
          height: 44,
          margin: const EdgeInsets.symmetric(horizontal: 12),
          color: AppColors.border,
        ),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Women Safety',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                'Safe Today... Strong Tomorrow...',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 13, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: Colors.white,
              shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
              elevation: 2,
              shadowColor: AppColors.primary.withValues(alpha: 0.2),
              child: IconButton(
                onPressed: onBellTap,
                iconSize: 28,
                padding: const EdgeInsets.all(12),
                icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textDark),
              ),
            ),
            if (notificationCount > 0)
              Positioned(
                right: -2,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  constraints: const BoxConstraints(minWidth: 22),
                  decoration: const BoxDecoration(
                    color: AppColors.sosRed,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$notificationCount',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
