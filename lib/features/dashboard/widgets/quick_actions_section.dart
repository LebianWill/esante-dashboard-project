import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

/// 2-column (mobile) / 4-column (tablet+) grid of action buttons.
class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  static const _actions = [
    _ActionData(icon: Icons.add_circle_outlined, label: 'Add Reading', isPrimary: true),
    _ActionData(icon: Icons.history,             label: 'History'),
    _ActionData(icon: Icons.analytics_outlined,  label: 'Analytics'),
    _ActionData(icon: Icons.sync,                label: 'Sync'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: AppColors.onSurface,
            height: 1.27,
          ),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 768 ? 4 : 2;
            const gap = 16.0;
            final itemWidth =
                (constraints.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: _actions
                  .map((a) => ActionButton(
                        icon: a.icon,
                        label: a.label,
                        isPrimary: a.isPrimary,
                        width: itemWidth,
                      ))
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

class _ActionData {
  final IconData icon;
  final String label;
  final bool isPrimary;
  const _ActionData({
    required this.icon,
    required this.label,
    this.isPrimary = false,
  });
}

/// Reusable pressable action tile used in the Quick Actions grid.
class ActionButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isPrimary;
  final double width;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.isPrimary = false,
    required this.width,
  });

  @override
  State<ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<ActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          width: widget.width,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: widget.isPrimary
                ? AppColors.primary
                : AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: widget.isPrimary
                ? null
                : Border.all(color: AppColors.outlineVariant),
            boxShadow: widget.isPrimary
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    )
                  ]
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 32,
                color: widget.isPrimary
                    ? AppColors.onPrimary
                    : AppColors.primary,
              ),
              const SizedBox(height: 8),
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.1,
                  color: widget.isPrimary
                      ? AppColors.onPrimary
                      : AppColors.onSurface,
                  height: 1.43,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}