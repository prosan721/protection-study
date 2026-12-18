import 'package:flutter/material.dart';

import '../app_colors.dart';
import 'card_box.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.name, this.photo, this.onTap});

  final String name;
  final ImageProvider? photo;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CardBox(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFF06292),
              ),
              child: CircleAvatar(
                radius: 38,
                backgroundColor: AppColors.primaryLight,
                backgroundImage: photo,
                child: photo == null
                    ? const Icon(Icons.person_rounded, size: 40, color: AppColors.primary)
                    : null,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      Icon(Icons.verified_user_rounded, color: AppColors.green, size: 18),
                      SizedBox(width: 6),
                      Text(
                        'Profile Active',
                        style: TextStyle(
                          color: AppColors.green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Stay Safe & Confident',
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
            const CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primaryLight,
              child: Icon(Icons.chevron_right_rounded, color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
