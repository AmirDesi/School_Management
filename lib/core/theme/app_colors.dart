import 'package:flutter/material.dart';

class AppColors {
  // Staff / Executive Palette (Calm, Clean, Dignified)
  static const Color staffPrimary = Color(0xFF1E3A8A); // Deep Navy
  static const Color staffPrimaryLight = Color(0xFF3B82F6);
  static const Color staffAccent = Color(0xFF0D9488); // Refined Teal

  // Student Palette (Modern, Energetic Teen Aesthetic - Clean, Not Childish)
  static const Color studentPrimary = Color(0xFF4F46E5); // Electric Indigo
  static const Color studentSecondary = Color(0xFF06B6D4); // Crisp Cyan
  static const Color studentViolet = Color(0xFF7C3AED); // Modern Violet

  // Semantic Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);
  static const Color info = Color(0xFF0EA5E9);

  // Backward-compatible aliases
  static const Color primary = staffPrimary;
  static const Color primaryLight = staffPrimaryLight;
  static const Color accent = Color(0xFFF59E0B);
  static const Color accentLight = Color(0xFFFDE68A);

  // Neutral Surfaces (Light)
  static const Color lightBg = Color(0xFFF4F6FA);
  static const Color lightCard = Colors.white;
  static const Color lightBorder = Color(0xFFE5E9F2);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);
  static const Color lightTextMuted = Color(0xFF94A3B8);

  // Neutral Surfaces (Dark)
  static const Color darkBg = Color(0xFF0B1120);
  static const Color darkCard = Color(0xFF151E32);
  static const Color darkBorder = Color(0xFF26334D);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkTextMuted = Color(0xFF64748B);

  static Color getRoleColor(String roleCode) {
    switch (roleCode) {
      case 'principal':
        return const Color(0xFF1E3A8A);
      case 'edu_vice':
        return const Color(0xFF0284C7);
      case 'exec_vice':
        return const Color(0xFF0D9488);
      case 'discipline':
        return const Color(0xFFD97706);
      case 'teacher':
        return const Color(0xFF059669);
      case 'counselor':
        return const Color(0xFF7C3AED);
      case 'student':
        return studentPrimary;
      case 'parent':
        return const Color(0xFFEA580C);
      default:
        return staffPrimary;
    }
  }
}
