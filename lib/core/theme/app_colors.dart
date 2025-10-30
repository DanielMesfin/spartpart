import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2E7D32); // Dark Green
  static const Color primaryLight = Color(0xFF60AD5E);
  static const Color primaryDark = Color(0xFF005005);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF4CAF50); // Light Green
  static const Color secondaryLight = Color(0xFF80E27E);
  static const Color secondaryDark = Color(0xFF087F23);
  
  // Accent Colors
  static const Color accent = Color(0xFFFFC107); // Amber
  static const Color accentLight = Color(0xFFFFF350);
  static const Color accentDark = Color(0xFFC79100);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color info = Color(0xFF2196F3);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFD32F2F);
  
  // Background & Surface Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color card = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textDisabled = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnSecondary = Color(0xFF000000);
  
  // Dark Theme Colors
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFA0A0A0);
  
  // Border Colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);
  
  // Other Colors
  static const Color disabled = Color(0xFFBDBDBD);
  static const Color shadow = Color(0x42000000);
  
  // Social Media Colors
  static const Color facebook = Color(0xFF1877F2);
  static const Color google = Color(0xFFDB4437);
  static const Color apple = Color(0xFF000000);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, accentLight],
  );
  
  // Helper method to get a color based on a string (for theming)
  static Color? fromString(String? colorName) {
    if (colorName == null) return null;
    
    switch (colorName.toLowerCase()) {
      case 'primary':
        return primary;
      case 'primarylight':
        return primaryLight;
      case 'primarydark':
        return primaryDark;
      case 'secondary':
        return secondary;
      case 'secondarylight':
        return secondaryLight;
      case 'secondarydark':
        return secondaryDark;
      case 'accent':
        return accent;
      case 'accentlight':
        return accentLight;
      case 'accentdark':
        return accentDark;
      case 'success':
        return success;
      case 'info':
        return info;
      case 'warning':
        return warning;
      case 'error':
        return error;
      case 'background':
        return background;
      case 'surface':
        return surface;
      case 'textprimary':
        return textPrimary;
      case 'textsecondary':
        return textSecondary;
      default:
        return null;
    }
  }
}
