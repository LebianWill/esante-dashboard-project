import 'package:flutter/material.dart';

/// Design tokens derived from the Tailwind config in the original HTML.
/// All colors are defined as static constants for compile-time safety.
abstract class AppColors {
  // ── Background / Surface ─────────────────────────────────────────────────
  static const background             = Color(0xFFF8F9FC);
  static const surface                = Color(0xFFF8F9FC);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  static const surfaceContainerLow    = Color(0xFFF2F3F6);
  static const surfaceContainer       = Color(0xFFEDEEF1);
  static const surfaceContainerHigh   = Color(0xFFE7E8EB);
  static const surfaceContainerHighest= Color(0xFFE1E2E5);
  static const surfaceVariant         = Color(0xFFE1E2E5);
  static const surfaceDim             = Color(0xFFD9DADD);
  static const surfaceBright          = Color(0xFFF8F9FC);

  // ── On-surface ───────────────────────────────────────────────────────────
  static const onSurface        = Color(0xFF191C1E);
  static const onSurfaceVariant = Color(0xFF424752);
  static const onBackground     = Color(0xFF191C1E);

  // ── Primary ──────────────────────────────────────────────────────────────
  static const primary              = Color(0xFF00488D);
  static const primaryContainer     = Color(0xFF005FB8);
  static const onPrimary            = Color(0xFFFFFFFF);
  static const primaryFixed         = Color(0xFFD6E3FF);
  static const primaryFixedDim      = Color(0xFFA8C8FF);
  static const onPrimaryFixed       = Color(0xFF001B3D);
  static const onPrimaryFixedVariant= Color(0xFF00468B);
  static const onPrimaryContainer   = Color(0xFFCADCFF);
  static const inversePrimary       = Color(0xFFA8C8FF);

  // ── Secondary ────────────────────────────────────────────────────────────
  static const secondary                = Color(0xFF565E71);
  static const secondaryContainer       = Color(0xFFDAE2F9);
  static const onSecondary              = Color(0xFFFFFFFF);
  static const onSecondaryContainer     = Color(0xFF5C6478);
  static const secondaryFixed           = Color(0xFFDAE2F9);
  static const secondaryFixedDim        = Color(0xFFBEC6DC);
  static const onSecondaryFixed         = Color(0xFF131B2C);
  static const onSecondaryFixedVariant  = Color(0xFF3F4759);

  // ── Tertiary ─────────────────────────────────────────────────────────────
  static const tertiary               = Color(0xFF37495F);
  static const tertiaryContainer      = Color(0xFF4F6178);
  static const onTertiary             = Color(0xFFFFFFFF);
  static const onTertiaryContainer    = Color(0xFFC9DCF7);
  static const tertiaryFixed          = Color(0xFFD1E4FF);
  static const tertiaryFixedDim       = Color(0xFFB5C8E2);
  static const onTertiaryFixed        = Color(0xFF081D30);
  static const onTertiaryFixedVariant = Color(0xFF36485E);

  // ── Error ────────────────────────────────────────────────────────────────
  static const error            = Color(0xFFBA1A1A);
  static const errorContainer   = Color(0xFFFFDAD6);
  static const onError          = Color(0xFFFFFFFF);
  static const onErrorContainer = Color(0xFF93000A);

  // ── Outline ──────────────────────────────────────────────────────────────
  static const outline        = Color(0xFF727783);
  static const outlineVariant = Color(0xFFC2C6D4);

  // ── Inverse ──────────────────────────────────────────────────────────────
  static const inverseSurface   = Color(0xFF2E3133);
  static const inverseOnSurface = Color(0xFFEFF1F4);

  // ── Semantic (non-Material) ───────────────────────────────────────────────
  /// Used for "Normal" status indicators (emerald-500)
  static const statusNormal      = Color(0xFF10B981);
  /// Emerald-100 background for achievement alert icon
  static const emeraldSubtle     = Color(0xFFD1FAE5);
  /// Emerald-700 icon color for achievement alert
  static const emeraldStrong     = Color(0xFF047857);
}