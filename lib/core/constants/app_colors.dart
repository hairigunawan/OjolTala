import 'package:flutter/material.dart';

/// Palet warna utama aplikasi Ojek Online.
/// Gunakan konstanta ini di seluruh app — jangan hardcode warna.
class AppColors {
  AppColors._();

  // ── Brand ──────────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF00C851);       // hijau utama
  static const Color primaryDark = Color(0xFF009624);
  static const Color primaryLight = Color(0xFF5EFC82);

  static const Color secondary = Color(0xFF0077FF);
  static const Color secondaryDark = Color(0xFF0050CB);

  // ── Neutral ────────────────────────────────────────────────────────────────
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color surfaceVariant = Color(0xFF2C2C2C);
  static const Color divider = Color(0xFF333333);

  // ── Text ───────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textDisabled = Color(0xFF666666);

  // ── Semantic ───────────────────────────────────────────────────────────────
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFA000);
  static const Color success = Color(0xFF00C851);
  static const Color info = Color(0xFF0288D1);

  // ── Status Order ───────────────────────────────────────────────────────────
  static const Color statusPending = Color(0xFFFFA000);
  static const Color statusAccepted = Color(0xFF0077FF);
  static const Color statusOngoing = Color(0xFF00C851);
  static const Color statusCompleted = Color(0xFF00C851);
  static const Color statusCancelled = Color(0xFFE53935);
}
