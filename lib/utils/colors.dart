import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF4F8CFF);
  static const Color secondary = Color(0xFF6A5BFF);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Color background = Color(0xFFF5F7FB);
  static const Color card = Colors.white;

  static const Color success = Color(0xFF2ECC71);
  static const Color warning = Color(0xFFF39C12);
  static const Color danger = Color(0xFFE74C3C);

  static Color shadow = Colors.black.withOpacity(0.08);
}

