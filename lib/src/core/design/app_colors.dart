import 'package:flutter/material.dart';

/// Study Mode color palette
/// Inspired by deep navy/charcoal for dark mode, white/soft grey for light mode
/// with a restrained accent color (deep blue)
class AppColors {
  // Light theme colors
  static const Color lightPrimary = Color(0xFF1E3A5F); // Deep navy
  static const Color lightPrimaryContainer = Color(0xFFE8EEF4);
  static const Color lightSecondary = Color(0xFF4A6B8C);
  static const Color lightSecondaryContainer = Color(0xFFE1E8EF);
  static const Color lightTertiary = Color(0xFF2D5A87);
  static const Color lightTertiaryContainer = Color(0xFFD6E4F0);

  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF5F7FA);
  static const Color lightSurfaceContainer = Color(0xFFEBEFF4);
  static const Color lightSurfaceContainerHigh = Color(0xFFE0E6ED);
  static const Color lightSurfaceContainerHighest = Color(0xFFD5DCE5);

  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightOnPrimaryContainer = Color(0xFF0D1B2A);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightOnSecondaryContainer = Color(0xFF0D1B2A);
  static const Color lightOnTertiary = Color(0xFFFFFFFF);
  static const Color lightOnTertiaryContainer = Color(0xFF0D1B2A);

  static const Color lightOnSurface = Color(0xFF0D1B2A);
  static const Color lightOnSurfaceVariant = Color(0xFF3D4A5C);
  static const Color lightOnBackground = Color(0xFF0D1B2A);

  static const Color lightOutline = Color(0xFF7A8B9E);
  static const Color lightOutlineVariant = Color(0xFFBFCBD9);

  static const Color lightError = Color(0xFFBA1A1A);
  static const Color lightErrorContainer = Color(0xFFFFDAD6);
  static const Color lightOnError = Color(0xFFFFFFFF);
  static const Color lightOnErrorContainer = Color(0xFF410002);

  static const Color lightBackground = Color(0xFFF8F9FB);
  static const Color lightInverseSurface = Color(0xFF2D3A4A);
  static const Color lightInverseOnSurface = Color(0xFFF0F2F5);
  static const Color lightInversePrimary = Color(0xFFB0C4DE);

  static const Color lightShadow = Color(0xFF0D1B2A);
  static const Color lightScrim = Color(0xFF0D1B2A);

  // Dark theme colors
  static const Color darkPrimary = Color(0xFFB0C4DE); // Light blue-gray
  static const Color darkPrimaryContainer = Color(0xFF2D3A4A);
  static const Color darkSecondary = Color(0xFF9BB5D1);
  static const Color darkSecondaryContainer = Color(0xFF3A4A5E);
  static const Color darkTertiary = Color(0xFF8AA8C8);
  static const Color darkTertiaryContainer = Color(0xFF3D4E63);

  static const Color darkSurface = Color(0xFF1A1F2E);
  static const Color darkSurfaceVariant = Color(0xFF2A3040);
  static const Color darkSurfaceContainer = Color(0xFF222838);
  static const Color darkSurfaceContainerHigh = Color(0xFF2D3548);
  static const Color darkSurfaceContainerHighest = Color(0xFF384055);

  static const Color darkOnPrimary = Color(0xFF0D1B2A);
  static const Color darkOnPrimaryContainer = Color(0xFFE8EEF4);
  static const Color darkOnSecondary = Color(0xFF0D1B2A);
  static const Color darkOnSecondaryContainer = Color(0xFFE8EEF4);
  static const Color darkOnTertiary = Color(0xFF0D1B2A);
  static const Color darkOnTertiaryContainer = Color(0xFFE8EEF4);

  static const Color darkOnSurface = Color(0xFFF0F2F5);
  static const Color darkOnSurfaceVariant = Color(0xFFBFCBD9);
  static const Color darkOnBackground = Color(0xFFF0F2F5);

  static const Color darkOutline = Color(0xFF8A9BB1);
  static const Color darkOutlineVariant = Color(0xFF5A6B7E);

  static const Color darkError = Color(0xFFFFB4AB);
  static const Color darkErrorContainer = Color(0xFF93000A);
  static const Color darkOnError = Color(0xFF690005);
  static const Color darkOnErrorContainer = Color(0xFFFFDAD6);

  static const Color darkBackground = Color(0xFF141926);
  static const Color darkInverseSurface = Color(0xFFE8EEF4);
  static const Color darkInverseOnSurface = Color(0xFF1A1F2E);
  static const Color darkInversePrimary = Color(0xFF1E3A5F);

  static const Color darkShadow = Color(0xFF000000);
  static const Color darkScrim = Color(0xFF000000);

  // Accent color (used for focus timer, primary actions)
  static const Color accent = Color(0xFF3B82F6); // Blue-500
  static const Color accentContainer = Color(0xFFDBEAFE);
  static const Color onAccent = Color(0xFFFFFFFF);
  static const Color onAccentContainer = Color(0xFF1E3A5F);

  // Success color
  static const Color success = Color(0xFF10B981);
  static const Color successContainer = Color(0xFFD1FAE5);
  static const Color onSuccess = Color(0xFFFFFFFF);

  // Warning color
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningContainer = Color(0xFFFEF3C7);
  static const Color onWarning = Color(0xFFFFFFFF);

  // Focus session colors
  static const Color focusActive = Color(0xFF3B82F6);
  static const Color focusBreak = Color(0xFF10B981);
  static const Color focusComplete = Color(0xFF8B5CF6);

  // Chart colors
  static const List<Color> chartColorsLight = [
    Color(0xFF1E3A5F),
    Color(0xFF3B82F6),
    Color(0xFF60A5FA),
    Color(0xFF93C5FD),
    Color(0xFFBFDBFE),
  ];

  static const List<Color> chartColorsDark = [
    Color(0xFFB0C4DE),
    Color(0xFF9BB5D1),
    Color(0xFF8AA8C8),
    Color(0xFF7A9BC0),
    Color(0xFF6A8EB8),
  ];

  // Gradients
  static const LinearGradient primaryGradientLight = LinearGradient(
    colors: [Color(0xFF1E3A5F), Color(0xFF2D5A87)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradientDark = LinearGradient(
    colors: [Color(0xFF2D3A4A), Color(0xFF1E3A5F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient focusGradientLight = LinearGradient(
    colors: [Color(0xFF3B82F6), Color(0xFF1E3A5F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient focusGradientDark = LinearGradient(
    colors: [Color(0xFF60A5FA), Color(0xFF2D3A4A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}