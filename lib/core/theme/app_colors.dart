import 'package:flutter/material.dart';

class AppColors {
  // Medical / Brand Colors
  static const Color medicalBlue = Color(0xFF4A90E2); // Primary
  static const Color medicalTeal = Color(0xFF50E3C2); // Secondary
  static const Color softGreen = Color(0xFF91E2A6); // Success
  static const Color warningAmber = Color(0xFFF5A623); // Warning
  
  // Neutrals
  static const Color lightBackground = Color(0xFFFAFAFA); // Off-white background
  static const Color white = Color(0xFFFFFFFF);
  
  // Text
  static const Color textPrimary = Color(0xFF333333); // Dark Grey
  static const Color textSecondary = Color(0xFF888888); // Muted Grey
  
  // Gradients
  static const LinearGradient splashGradient = LinearGradient(
    colors: [medicalBlue, medicalTeal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
