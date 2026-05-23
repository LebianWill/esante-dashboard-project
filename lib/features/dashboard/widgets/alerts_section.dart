import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

/// "Recent Alerts" section with two alert cards matching the original HTML.
class AlertsSection extends StatelessWidget {
  const AlertsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Alerts',
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: AppColors.onSurface,
            height: 1.27,
          ),
        ),
        const SizedBox(height: 16),
        AlertCard(
          iconData: Icons.emoji_events,
          iconColor: AppColors.emeraldStrong,
          iconBgColor: AppColors.emeraldSubtle,
          message: 'Goal achieved: 3 days in range',
          timeAgo: '2 hours ago',
          // secondaryContainer at 30% opacity
          cardColor: AppColors.secondaryContainer.withOpacity(0.30),
          borderColor: AppColors.outlineVariant.withOpacity(0.30),
        ),
        const SizedBox(height: 8),
        const AlertCard(
          iconData: Icons.info_outline,
          iconColor: AppColors.primary,
          iconBgColor: AppColors.primaryFixed,
          message: 'Time for post-lunch check',
          timeAgo: '4 hours ago',
          cardColor: AppColors.surfaceContainerLowest,
          borderColor: AppColors.outlineVariant,
        ),
      ],
    );
  }
}

/// A single alert row card. Extracted so each alert is independently composable.
class AlertCard extends StatelessWidget {
  final IconData iconData;
  final Color iconColor;
  final Color iconBgColor;
  final String message;
  final String timeAgo;
  final Color cardColor;
  final Color borderColor;

  const AlertCard({
    super.key,
    required this.iconData,
    required this.iconColor,
    required this.iconBgColor,
    required this.message,
    required this.timeAgo,
    required this.cardColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          // Icon badge
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(iconData, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          // Text column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.onSurface,
                  height: 1.5,
                ),
              ),
              Text(
                timeAgo,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.outline,
                  height: 1.33,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}