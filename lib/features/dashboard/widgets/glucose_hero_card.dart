import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

/// The large centered card showing the current glucose reading,
/// status badge, and trend direction — the visual hero of the dashboard.
class GlucoseHeroCard extends StatelessWidget {
  final int glucoseValue;

  const GlucoseHeroCard({super.key, required this.glucoseValue});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00488D).withOpacity(0.15),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        children: [
          _StatusBadge(),
          const SizedBox(height: 4),
          _GlucoseReading(value: glucoseValue),
          const SizedBox(height: 8),
          _TrendIndicator(),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: const BoxDecoration(
            color: AppColors.statusNormal,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'Normal',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.secondary,
            letterSpacing: 0.1,
            height: 1.43,
          ),
        ),
      ],
    );
  }
}

class _GlucoseReading extends StatelessWidget {
  final int value;
  const _GlucoseReading({required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          '$value',
          style: GoogleFonts.inter(
            fontSize: 57,
            fontWeight: FontWeight.w600,
            color: AppColors.onSurface,
            letterSpacing: -0.02 * 57,
            height: 1.12,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          'mg/dL',
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: AppColors.onSurfaceVariant,
            height: 1.27,
          ),
        ),
      ],
    );
  }
}

class _TrendIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.trending_flat, color: AppColors.primary, size: 24),
        const SizedBox(width: 4),
        Text(
          'STEADY',
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.primary,
            letterSpacing: 1.2,
            height: 1.33,
          ),
        ),
      ],
    );
  }
}