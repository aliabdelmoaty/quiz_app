import 'package:flutter/material.dart';

class AppTheme {
  // Prevent instantiation
  AppTheme._();

  // Optimized color constants
  static const primaryColor = Color(0xFF3F51B5);
  static const secondaryColor = Color(0xFF00BCD4);
  static const backgroundColor = Color(0xFFFAFAFA);
  static const surfaceColor = Colors.white;
  static const errorColor = Color(0xFFE57373);
  static const successColor = Color(0xFF81C784);
  static const textPrimaryColor = Color(0xFF263238);
  static const textSecondaryColor = Color(0xFF607D8B);

  // Design constants
  static const cardBorderRadius = 12.0;
  static const buttonBorderRadius = 12.0;
  static const defaultPadding = 16.0;
  static const defaultAnimationDuration = Duration(milliseconds: 200);

  // Responsive breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  // Responsive spacing
  static double getResponsivePadding(double screenWidth) {
    if (screenWidth < mobileBreakpoint) return 12.0;
    if (screenWidth < tabletBreakpoint) return 16.0;
    return 24.0;
  }

  static double getResponsiveFontSize(double screenWidth) {
    if (screenWidth < mobileBreakpoint) return 14.0;
    if (screenWidth < tabletBreakpoint) return 16.0;
    return 18.0;
  }

  // Cache gradients for better performance
  static final primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryColor, primaryColor.withOpacity(0.7)],
  );

  static ThemeData get theme => ThemeData(
        useMaterial3: true, // Enable Material 3 for better performance
        primaryColor: primaryColor,
        colorScheme: const ColorScheme.light(
          primary: primaryColor,
          secondary: secondaryColor,
          error: errorColor,
          surface: surfaceColor,
          background: backgroundColor,
        ).copyWith(
          shadow: Colors.grey[300],
        ),
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          elevation: 0,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(buttonBorderRadius),
            ),
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardBorderRadius),
          ),
          color: surfaceColor,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: textPrimaryColor),
          bodyMedium: TextStyle(color: textPrimaryColor),
          titleLarge: TextStyle(color: textPrimaryColor),
          titleMedium: TextStyle(color: textSecondaryColor),
        ),
      );
}
