import 'package:flutter/material.dart';

/// App color scheme with Dark Mode support
/// Professional color palette for modern UI
class AppColors {
  // Primary Brown shades - Light Mode
  static const Color primaryBrown = Color(0xFF8B4513);
  static const Color darkBrown = Color(0xFF654321);
  static const Color lightBrown = Color(0xFFD2691E);
  static const Color brownAccent = Color(0xFFA0522D);
  
  // Primary Brown shades - Dark Mode
  static const Color primaryBrownDark = Color(0xFFD4A574);
  static const Color darkBrownDark = Color(0xFF8B6F47);
  static const Color lightBrownDark = Color(0xFFE8C4A0);
  
  // White & Neutral shades - Light Mode
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFFAFAFA);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  
  // Dark Mode colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkSurfaceVariant = Color(0xFF2C2C2C);
  static const Color darkTextPrimary = Color(0xFFE0E0E0);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);
  
  // Status colors (work in both modes)
  static const Color success = Color(0xFF4CAF50);
  static const Color successDark = Color(0xFF66BB6A);
  static const Color error = Color(0xFFE53935);
  static const Color errorDark = Color(0xFFEF5350);
  static const Color warning = Color(0xFFFF9800);
  static const Color warningDark = Color(0xFFFFB74D);
  static const Color info = Color(0xFF2196F3);
  static const Color infoDark = Color(0xFF42A5F5);
  
  // Glassmorphism colors - Light Mode
  static const Color glassWhite = Color(0x80FFFFFF);
  static const Color glassBrown = Color(0x808B4513);
  
  // Glassmorphism colors - Dark Mode
  static const Color glassDark = Color(0x801E1E1E);
  static const Color glassBrownDark = Color(0x80D4A574);
  
  // Gradient colors - Light Mode
  static const LinearGradient brownGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [darkBrown, primaryBrown, lightBrown],
  );
  
  static const LinearGradient whiteGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [pureWhite, offWhite],
  );
  
  // Gradient colors - Dark Mode
  static const LinearGradient brownGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2C1810), Color(0xFF3D2817), Color(0xFF4A3424)],
  );
  
  // Shadow colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowMedium = Color(0x33000000);
  static const Color shadowDark = Color(0x4D000000);
  static const Color shadowDarkMode = Color(0x80000000);
  
  // Get colors based on brightness
  static Color getBackgroundColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkBackground : offWhite;
  }
  
  static Color getSurfaceColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkSurface : pureWhite;
  }
  
  static Color getTextPrimary(Brightness brightness) {
    return brightness == Brightness.dark ? darkTextPrimary : darkBrown;
  }
  
  static Color getTextSecondary(Brightness brightness) {
    return brightness == Brightness.dark ? darkTextSecondary : darkGray;
  }
  
  static Color getPrimaryColor(Brightness brightness) {
    return brightness == Brightness.dark ? primaryBrownDark : primaryBrown;
  }
  
  static LinearGradient getGradient(Brightness brightness) {
    return brightness == Brightness.dark ? brownGradientDark : brownGradient;
  }
}
