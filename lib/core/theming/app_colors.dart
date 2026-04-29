import 'package:flutter/material.dart';

/// ─────────────────────────────────────────────────────────────
///  AURORA PREMIUM  –  Single stunning dark palette
///  Concept: Deep midnight cosmos with electric neon accents
/// ─────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  // ── Core palette ──────────────────────────────────────────────
  static const Color bgDeep = Color(0xFF070B14); // deepest background
  static const Color bgBase = Color(0xFF0D1321); // base background
  static const Color bgSurface = Color(0xFF111928); // surface / sheets
  static const Color bgCard = Color(0xFF16202F); // cards
  static const Color bgCardAlt = Color(0xFF1C2B3E); // elevated cards

  // ── Border / divider ─────────────────────────────────────────
  static const Color border = Color(0xFF1E3050);
  static const Color borderLight = Color(0xFF2D4A7A);

  // ── Text ─────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFF0F4FF);
  static const Color textSecondary = Color(0xFF7A92B4);
  static const Color textHint = Color(0xFF3D5475);

  // ── Brand colors ─────────────────────────────────────────────
  static const Color primary = Color(0xFF6C63FF); // electric indigo
  static const Color secondary = Color(0xFF00D4FF); // electric cyan
  static const Color accent = Color(0xFFFF6B9D); // neon rose

  // ── Status ───────────────────────────────────────────────────
  static const Color success = Color(0xFF00E5A0); // neon mint
  static const Color warning = Color(0xFFFFB83F); // amber
  static const Color error = Color(0xFFFF4D6A); // neon red
  static const Color info = Color(0xFF00C8FF); // bright cyan

  // ── Task status ──────────────────────────────────────────────
  static const Color pending = Color(0xFF4A6080);
  static const Color inProgress = Color(0xFF3D9BFF);
  static const Color review = Color(0xFFFFB83F);
  static const Color done = Color(0xFF00E5A0);

  // ── Priority ─────────────────────────────────────────────────
  static const Color priorityLow = Color(0xFF00E5A0);
  static const Color priorityMedium = Color(0xFFFFB83F);
  static const Color priorityHigh = Color(0xFFFF4D6A);

  // ── Gradients ────────────────────────────────────────────────
  /// Hero brand gradient — indigo → violet → pink
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFFAA63FF), Color(0xFFFF63B8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Teal→Blue accent gradient
  static const LinearGradient cyanGradient = LinearGradient(
    colors: [Color(0xFF00D4FF), Color(0xFF3D9BFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Warm rose→orange gradient
  static const LinearGradient roseGradient = LinearGradient(
    colors: [Color(0xFFFF4D6A), Color(0xFFFF9A3C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Emerald→teal gradient (success)
  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF00E5A0), Color(0xFF00C8D4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Subtle card gradient
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF16202F), Color(0xFF1C2B3E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Background mesh gradient
  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF070B14), Color(0xFF0D1321), Color(0xFF0B1829)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // ── Glow box shadows ────────────────────────────────────────
  static List<BoxShadow> glowPrimary = [
    BoxShadow(
        color: primary.withValues(alpha: 0.35),
        blurRadius: 20,
        spreadRadius: -4),
  ];
  static List<BoxShadow> glowCyan = [
    BoxShadow(
        color: secondary.withValues(alpha: 0.35),
        blurRadius: 20,
        spreadRadius: -4),
  ];
  static List<BoxShadow> glowSuccess = [
    BoxShadow(
        color: success.withValues(alpha: 0.35),
        blurRadius: 20,
        spreadRadius: -4),
  ];
  static List<BoxShadow> glowRose = [
    BoxShadow(
        color: accent.withValues(alpha: 0.35),
        blurRadius: 20,
        spreadRadius: -4),
  ];
  static List<BoxShadow> glowCard = [
    BoxShadow(
        color: Color(0xFF000000).withValues(alpha: 0.4),
        blurRadius: 24,
        offset: Offset(0, 8)),
  ];

  // ── Context-aware aliases (always dark) ──────────────────────
  static Color get background => bgBase;
  static Color get surface => bgSurface;
  static Color get card => bgCard;
  static Color get cardVariant => bgCardAlt;
  // keep old API working
  static Color get textPrimaryC => textPrimary;
  static Color get textSecondaryC => textSecondary;
  static Color get textHintC => textHint;
}
