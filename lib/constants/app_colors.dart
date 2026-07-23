import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  //Brand — Iris
  static const Color primary = Color(0xFF6E4FF0); // iris violet — actions, active states
  static const Color secondary = Color(0xFFCBB8FF); // light lavender — supporting fills
  static const Color accent = Color(0xFF9C6ADE); // soft orchid-iris — icons, highlights

  //Surface
  static const Color bgPrimary = Color(0xFF2C1F54); // deep iris/violet page background
  static const Color bgSecondary = Color(0xFFFFFFFF); // card surfaces
  static const Color divider = Color(0xFFEAE5F7); // hairlines, subtle separators (used on card surfaces)

  //Text — for content inside cards (bgSecondary)
  static const Color textPrimary = Color(0xFF231942); // deep iris-black
  static const Color textSecondary = Color(0xFF8E86A6); // muted violet-grey

  //Text — for content sitting directly on bgPrimary
  static const Color textOnBg = Color(0xFFF3EEFF); // near-white lavender
  static const Color textOnBgMuted = Color(0xFFB6A9DE); // muted lavender

  //Status
  static const Color danger = Color(0xFFE5484D);
  static const Color success = Color(0xFF2F9E6E);
  static const Color warning = Color(0xFFF0A63B);
  static const Color info = Color(0xFF6E4FF0); // aliases primary for icon consistency
}
