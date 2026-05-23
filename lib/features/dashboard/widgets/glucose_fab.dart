import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Rounded-square FAB positioned above the bottom nav bar on the right side.
/// Uses [AppColors.primaryContainer] as background with a press-scale effect.
class GlucoseFab extends StatefulWidget {
  const GlucoseFab({super.key});

  @override
  State<GlucoseFab> createState() => _GlucoseFabState();
}

class _GlucoseFabState extends State<GlucoseFab> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 80),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.90 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.20),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.add,
              size: 32,
              color: AppColors.onPrimaryContainer, // #CADCFF
            ),
          ),
        ),
      ),
    );
  }
}