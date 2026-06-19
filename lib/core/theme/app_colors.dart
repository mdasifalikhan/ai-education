import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Primary Palette ──
  static const Color primary = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFF6366F1);
  static const Color primaryDark = Color(0xFF3730A3);

  // ── Secondary / Accent ──
  static const Color secondary = Color(0xFF7C3AED);
  static const Color secondaryLight = Color(0xFF8B5CF6);
  static const Color accent = Color(0xFF06B6D4);
  static const Color accentLight = Color(0xFF22D3EE);

  // ── Dark Theme Surfaces ──
  static const Color darkBg = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkCard = Color(0xFF1E293B);
  static const Color darkCardElevated = Color(0xFF334155);
  static const Color darkDivider = Color(0xFF334155);

  // ── Light Theme Surfaces ──
  static const Color lightBg = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardElevated = Color(0xFFF1F5F9);
  static const Color lightDivider = Color(0xFFE2E8F0);

  // ── Text Colors ──
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkTextTertiary = Color(0xFF64748B);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);
  static const Color lightTextTertiary = Color(0xFF94A3B8);

  // ── Semantic Colors ──
  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFF34D399);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFBBF24);
  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFF87171);
  static const Color info = Color(0xFF3B82F6);

  // ── Module Gradient Colors ──
  static const List<List<Color>> moduleGradients = [
    [Color(0xFF4F46E5), Color(0xFF7C3AED)], // Indigo → Violet
    [Color(0xFF06B6D4), Color(0xFF3B82F6)], // Cyan → Blue
    [Color(0xFF10B981), Color(0xFF06B6D4)], // Emerald → Cyan
    [Color(0xFFF59E0B), Color(0xFFEF4444)], // Amber → Red
    [Color(0xFF8B5CF6), Color(0xFFEC4899)], // Violet → Pink
    [Color(0xFF3B82F6), Color(0xFF6366F1)], // Blue → Indigo
    [Color(0xFFEF4444), Color(0xFFF97316)], // Red → Orange
    [Color(0xFF14B8A6), Color(0xFF10B981)], // Teal → Emerald
  ];

  // ── Glassmorphism ──
  static Color glassWhite(double opacity) => Colors.white.withValues(alpha: opacity);
  static Color glassBlack(double opacity) => Colors.black.withValues(alpha: opacity);
  static Color glassPrimary(double opacity) => primary.withValues(alpha: opacity);
}
