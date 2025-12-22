import 'package:flutter/material.dart';

class AppTheme {
  static final light = ColorScheme(
    brightness: Brightness.light,
    primary: const Color(0xFF2563EB),
    onPrimary: Colors.white,
    secondary: const Color(0xFF64748B),
    onSecondary: Colors.white,
    surface: const Color(0xFFF8FAFC),
    onSurface: const Color(0xFF0F172A),
    primaryContainer: const Color(0xFFEFF6FF),
    onPrimaryContainer: const Color(0xFF1E3A8A),
    error: const Color(0xFFDC2626),
    onError: Colors.white,
  );

  static final dark = ColorScheme(
    brightness: Brightness.dark,
    primary: const Color(0xFF60A5FA),
    onPrimary: const Color(0xFF020617),
    secondary: const Color(0xFF94A3B8),
    onSecondary: const Color(0xFF020617),
    surface: const Color(0xFF020617),
    onSurface: const Color(0xFFE5E7EB),
    primaryContainer: const Color(0xFF1E293B),
    onPrimaryContainer: const Color(0xFFE0F2FE),
    error: const Color(0xFFF87171),
    onError: const Color(0xFF450A0A),
  );
}
