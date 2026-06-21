import 'package:flutter/material.dart';

/// Centralized color tokens. Primary accent is near-black (matches the
/// "enterprise console" direction) — colors below intentionally avoid blue
/// as the main accent; blue/green/amber/red are reserved for status badges.
class AppColors {
  AppColors._();

  static const bg = Color(0xFFFAFAFA);
  static const surface = Color(0xFFFFFFFF);
  static const hover = Color(0xFFF4F4F5);
  static const border = Color(0xFFE4E4E7);
  static const border2 = Color(0xFFD1D1D6);

  static const ink = Color(0xFF09090B); // primary accent
  static const ink2 = Color(0xFF52525B);
  static const ink3 = Color(0xFFA1A1AA);

  // Semantic status colors — used for badges only.
  static const danger = Color(0xFFB91C1C);
  static const dangerBg = Color(0xFFFEF2F2);
  static const dangerBorder = Color(0xFFFECDD3);

  static const warning = Color(0xFFB45309);
  static const warningBg = Color(0xFFFEF3C7);

  static const success = Color(0xFF15803D);
  static const successBg = Color(0xFFDCFCE7);

  static const info = Color(0xFF1D4ED8);
  static const infoBg = Color(0xFFDBEAFE);

  static const neutral = Color(0xFF374151);
  static const neutralBg = Color(0xFFF3F4F6);

  /// Deterministic avatar palette for rep/customer initials.
  static const avatarPalette = <Color>[
    Color(0xFF09090B),
    Color(0xFF334155),
    Color(0xFF7C3AED),
    Color(0xFF0D9488),
    Color(0xFFB45309),
    Color(0xFF0E7490),
  ];
}
