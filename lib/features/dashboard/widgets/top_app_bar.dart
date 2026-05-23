import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

/// Sticky header bar with the GlycoTrack wordmark, notification bell,
/// and user avatar — mirrors the HTML <header> element.
class TopAppBar extends StatelessWidget {
  const TopAppBar({super.key});

  static const _avatarUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDzT4KLnSNmprW0fHPKqX8LwAm96uAsW4qC2TIRyuPz03ffUGQHl6HaE1pt0IOo1phFI1hVQYq0D-Alqhw9geiTg-Ebj64zCIUBCM5lPaMdpiWBl2Tt8Z2KNUlLfHXdFjJPWcB9NfeYJvzxmerKFrm6WUKQy8Hku_kTstJY3gEVbHP4rvH1OF-7Q-EUC989MMcPWyzuXLJq2_vjyCaUW24xIfXjBq_yalowBhFzE3w25w26KZuvvkB5c__YZ6Nw8G4tI0atyRUbIZQ';

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border(
          bottom: BorderSide(color: AppColors.outlineVariant),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'GlycoTrack',
            style: GoogleFonts.inter(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              height: 1.29,
            ),
          ),
          Row(
            children: [
              // Notification bell
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  child: const Icon(
                    Icons.notifications_outlined,
                    color: AppColors.onSurfaceVariant,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Avatar
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.outlineVariant),
                    image: const DecorationImage(
                      image: NetworkImage(_avatarUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}