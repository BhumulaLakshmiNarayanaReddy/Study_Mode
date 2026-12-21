import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'app_spacing.dart';

/// Study Mode theme configuration
/// Provides light, dark, and system themes with Material 3
class AppTheme {
  static ThemeData get lightTheme {
    final ColorScheme colorScheme = const ColorScheme.light(
      primary: AppColors.lightPrimary,
      primaryContainer: AppColors.lightPrimaryContainer,
      secondary: AppColors.lightSecondary,
      secondaryContainer: AppColors.lightSecondaryContainer,
      tertiary: AppColors.lightTertiary,
      tertiaryContainer: AppColors.lightTertiaryContainer,
      surface: AppColors.lightSurface,
      surfaceContainer: AppColors.lightSurfaceContainer,
      surfaceContainerHigh: AppColors.lightSurfaceContainerHigh,
      surfaceContainerHighest: AppColors.lightSurfaceContainerHighest,
      onPrimary: AppColors.lightOnPrimary,
      onPrimaryContainer: AppColors.lightOnPrimaryContainer,
      onSecondary: AppColors.lightOnSecondary,
      onSecondaryContainer: AppColors.lightOnSecondaryContainer,
      onTertiary: AppColors.lightOnTertiary,
      onTertiaryContainer: AppColors.lightOnTertiaryContainer,
      onSurface: AppColors.lightOnSurface,
      onSurfaceVariant: AppColors.lightOnSurfaceVariant,
      outline: AppColors.lightOutline,
      outlineVariant: AppColors.lightOutlineVariant,
      error: AppColors.lightError,
      errorContainer: AppColors.lightErrorContainer,
      onError: AppColors.lightOnError,
      onErrorContainer: AppColors.lightOnErrorContainer,
      inverseSurface: AppColors.lightInverseSurface,
      inversePrimary: AppColors.lightInversePrimary,
      shadow: AppColors.lightShadow,
      scrim: AppColors.lightScrim,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: Brightness.light,
      textTheme: AppTypography.lightTextTheme,
      scaffoldBackgroundColor: AppColors.lightBackground,
      canvasColor: AppColors.lightSurface,

      // AppBar theme
      appBarTheme: AppBarTheme(
        elevation: AppSpacing.elevationNone,
        scrolledUnderElevation: AppSpacing.elevationLow,
        backgroundColor: AppColors.lightSurface,
        foregroundColor: AppColors.lightOnSurface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: AppTypography.titleLarge.copyWith(
          color: AppColors.lightOnSurface,
        ),
        iconTheme: IconThemeData(
          color: AppColors.lightOnSurface,
          size: AppSpacing.iconLg,
        ),
        actionsIconTheme: IconThemeData(
          color: AppColors.lightOnSurface,
          size: AppSpacing.iconLg,
        ),
      ),

      // Card theme
      cardTheme: CardThemeData(
        elevation: AppSpacing.elevationLow,
        shadowColor: AppColors.lightShadow.withValues(alpha: 0.1),
        surfaceTintColor: Colors.transparent,
        color: AppColors.lightSurface,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.cardBorderRadius,
          side: BorderSide(
            color: AppColors.lightOutlineVariant.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),

      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: AppSpacing.elevationNone,
          shadowColor: Colors.transparent,
          backgroundColor: AppColors.lightPrimary,
          foregroundColor: AppColors.lightOnPrimary,
          surfaceTintColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
          textStyle: AppTypography.buttonText,
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith<Color?>(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.pressed)) {
                return AppColors.lightOnPrimary.withValues(alpha: 0.1);
              }
              if (states.contains(WidgetState.hovered)) {
                return AppColors.lightOnPrimary.withValues(alpha: 0.08);
              }
              return null;
            },
          ),
        ),
      ),

      // Filled button theme
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.onAccent,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
          textStyle: AppTypography.buttonText,
        ),
      ),

      // Outlined button theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.lightPrimary,
          side: BorderSide(
            color: AppColors.lightOutline,
            width: 1.5,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
          textStyle: AppTypography.buttonText,
        ),
      ),

      // Text button theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.lightPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
          textStyle: AppTypography.buttonText,
        ),
      ),

      // Icon button theme
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: AppColors.lightOnSurfaceVariant,
          backgroundColor: Colors.transparent,
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
        ),
      ),

      // Floating action button theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: AppSpacing.elevationMedium,
        focusElevation: AppSpacing.elevationHigh,
        hoverElevation: AppSpacing.elevationMedium,
        highlightElevation: AppSpacing.elevationHigh,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.onAccent,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.fabBorderRadius,
        ),
        extendedTextStyle: AppTypography.buttonText,
        extendedPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.md,
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightSurfaceContainer,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.lightOutlineVariant,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.lightOutlineVariant,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.accent,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.lightError,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.lightError,
            width: 2,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.lightOutlineVariant.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        labelStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.lightOnSurfaceVariant,
        ),
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.lightOnSurfaceVariant.withValues(alpha: 0.6),
        ),
        errorStyle: AppTypography.bodySmall.copyWith(
          color: AppColors.lightError,
        ),
        floatingLabelStyle: AppTypography.bodySmall.copyWith(
          color: AppColors.accent,
        ),
        prefixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return AppColors.accent;
          }
          return AppColors.lightOnSurfaceVariant;
        }),
        suffixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return AppColors.accent;
          }
          return AppColors.lightOnSurfaceVariant;
        }),
      ),

      // Checkbox theme
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accent;
            }
            return Colors.transparent;
          },
        ),
        checkColor: WidgetStateProperty.all(AppColors.onAccent),
        overlayColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return AppColors.accent.withValues(alpha: 0.1);
            }
            if (states.contains(WidgetState.focused)) {
              return AppColors.accent.withValues(alpha: 0.1);
            }
            return Colors.transparent;
          },
        ),
        side: BorderSide(
          color: AppColors.lightOutline,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        ),
        materialTapTargetSize: MaterialTapTargetSize.padded,
        visualDensity: VisualDensity.compact,
      ),

      // Radio theme
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accent;
            }
            return AppColors.lightOnSurfaceVariant;
          },
        ),
        overlayColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return AppColors.accent.withValues(alpha: 0.1);
            }
            return Colors.transparent;
          },
        ),
        materialTapTargetSize: MaterialTapTargetSize.padded,
        visualDensity: VisualDensity.compact,
      ),

      // Switch theme
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accent;
            }
            return AppColors.lightOutline;
          },
        ),
        trackColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accent.withValues(alpha: 0.5);
            }
            return AppColors.lightOutlineVariant;
          },
        ),
        overlayColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return AppColors.accent.withValues(alpha: 0.1);
            }
            return Colors.transparent;
          },
        ),
        materialTapTargetSize: MaterialTapTargetSize.padded,
      ),

      // Slider theme
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.accent,
        inactiveTrackColor: AppColors.lightOutlineVariant,
        thumbColor: AppColors.accent,
        overlayColor: AppColors.accent.withValues(alpha: 0.1),
        valueIndicatorColor: AppColors.accent,
        valueIndicatorTextStyle: AppTypography.labelSmall.copyWith(
          color: AppColors.onAccent,
        ),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
      ),

      // Chip theme
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.lightSurfaceContainer,
        disabledColor: AppColors.lightSurfaceContainerHighest,
        selectedColor: AppColors.accentContainer,
        secondarySelectedColor: AppColors.accentContainer,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        labelStyle: AppTypography.labelMedium.copyWith(
          color: AppColors.lightOnSurface,
        ),
        secondaryLabelStyle: AppTypography.labelMedium.copyWith(
          color: AppColors.onAccentContainer,
        ),
        brightness: Brightness.light,
        elevation: AppSpacing.elevationNone,
        pressElevation: AppSpacing.elevationLow,
        shadowColor: AppColors.lightShadow.withValues(alpha: 0.1),
        surfaceTintColor: Colors.transparent,
        side: BorderSide(
          color: AppColors.lightOutlineVariant,
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.chipBorderRadius,
        ),
      ),

      // Divider theme
      dividerTheme: DividerThemeData(
        color: AppColors.lightOutlineVariant,
        thickness: 1,
        space: AppSpacing.md,
        indent: 0,
        endIndent: 0,
      ),

      // List tile theme
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
        ),
        tileColor: Colors.transparent,
        selectedTileColor: AppColors.accentContainer,
        iconColor: AppColors.lightOnSurfaceVariant,
        textColor: AppColors.lightOnSurface,
        titleTextStyle: AppTypography.bodyLarge.copyWith(
          color: AppColors.lightOnSurface,
        ),
        subtitleTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.lightOnSurfaceVariant,
        ),
        leadingAndTrailingTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.lightOnSurfaceVariant,
        ),
        dense: false,
        horizontalTitleGap: AppSpacing.md,
        minVerticalPadding: AppSpacing.sm,
      ),

      // Bottom navigation bar theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.lightSurface,
        selectedItemColor: AppColors.accent,
        unselectedItemColor: AppColors.lightOnSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        elevation: AppSpacing.elevationMedium,
        selectedLabelStyle: AppTypography.labelSmall,
        unselectedLabelStyle: AppTypography.labelSmall,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
      ),

      // Navigation bar theme (Material 3)
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.lightSurface,
        indicatorColor: AppColors.accentContainer,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppTypography.labelSmall.copyWith(
                color: AppColors.accent,
                fontWeight: FontWeight.w600,
              );
            }
            return AppTypography.labelSmall.copyWith(
              color: AppColors.lightOnSurfaceVariant,
            );
          },
        ),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return IconThemeData(
                color: AppColors.accent,
                size: AppSpacing.iconLg,
              );
            }
            return IconThemeData(
              color: AppColors.lightOnSurfaceVariant,
              size: AppSpacing.iconLg,
            );
          },
        ),
        height: 72,
        elevation: AppSpacing.elevationMedium,
        shadowColor: AppColors.lightShadow.withValues(alpha: 0.1),
        surfaceTintColor: Colors.transparent,
      ),

      // Dialog theme
      dialogTheme: DialogThemeData(
        elevation: AppSpacing.elevationOverlay,
        backgroundColor: AppColors.lightSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.dialogBorderRadius,
        ),
        titleTextStyle: AppTypography.titleLarge.copyWith(
          color: AppColors.lightOnSurface,
        ),
        contentTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.lightOnSurfaceVariant,
        ),
        alignment: Alignment.center,
      ),

      // Bottom sheet theme
      bottomSheetTheme: BottomSheetThemeData(
        elevation: AppSpacing.elevationOverlay,
        backgroundColor: AppColors.lightSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.sheetBorderRadius,
        ),
        clipBehavior: Clip.antiAlias,
        constraints: const BoxConstraints(
          maxWidth: double.infinity,
        ),
      ),

      // Snack bar theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.lightInverseSurface,
        contentTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.lightInverseOnSurface,
        ),
        actionTextColor: AppColors.accent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
        ),
        elevation: AppSpacing.elevationHigh,

      ),

      // Tooltip theme
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.lightInverseSurface,
          borderRadius: AppSpacing.buttonBorderRadius,
        ),
        textStyle: AppTypography.bodySmall.copyWith(
          color: AppColors.lightInverseOnSurface,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        verticalOffset: 8,
        preferBelow: true,
      ),

      // Progress indicator theme
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.accent,
        linearTrackColor: AppColors.lightOutlineVariant,
        circularTrackColor: AppColors.lightOutlineVariant,
        refreshBackgroundColor: AppColors.lightSurfaceContainer,
      ),

      // Tab bar theme
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.accent,
        unselectedLabelColor: AppColors.lightOnSurfaceVariant,
        indicatorColor: AppColors.accent,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: AppTypography.labelLarge,
        unselectedLabelStyle: AppTypography.labelLarge,
        dividerColor: Colors.transparent,
        overlayColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return AppColors.accent.withValues(alpha: 0.08);
            }
            return Colors.transparent;
          },
        ),
      ),

      // Expansion tile theme
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: AppColors.lightSurface,
        collapsedBackgroundColor: AppColors.lightSurface,
        textColor: AppColors.lightOnSurface,
        collapsedTextColor: AppColors.lightOnSurface,
        iconColor: AppColors.lightOnSurfaceVariant,
        collapsedIconColor: AppColors.lightOnSurfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          side: BorderSide(
            color: AppColors.lightOutlineVariant,
            width: 1,
          ),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          side: BorderSide(
            color: AppColors.lightOutlineVariant,
            width: 1,
          ),
        ),
        childrenPadding: AppSpacing.cardHorizontal,
        tilePadding: AppSpacing.cardHorizontal,
        expandedAlignment: Alignment.centerLeft,
      ),
    );
  }

  static ThemeData get darkTheme {
    final ColorScheme colorScheme = const ColorScheme.dark(
      primary: AppColors.darkPrimary,
      primaryContainer: AppColors.darkPrimaryContainer,
      secondary: AppColors.darkSecondary,
      secondaryContainer: AppColors.darkSecondaryContainer,
      tertiary: AppColors.darkTertiary,
      tertiaryContainer: AppColors.darkTertiaryContainer,
      surface: AppColors.darkSurface,
      surfaceContainer: AppColors.darkSurfaceContainer,
      surfaceContainerHigh: AppColors.darkSurfaceContainerHigh,
      surfaceContainerHighest: AppColors.darkSurfaceContainerHighest,
      onPrimary: AppColors.darkOnPrimary,
      onPrimaryContainer: AppColors.darkOnPrimaryContainer,
      onSecondary: AppColors.darkOnSecondary,
      onSecondaryContainer: AppColors.darkOnSecondaryContainer,
      onTertiary: AppColors.darkOnTertiary,
      onTertiaryContainer: AppColors.darkOnTertiaryContainer,
      onSurface: AppColors.darkOnSurface,
      onSurfaceVariant: AppColors.darkOnSurfaceVariant,
      outline: AppColors.darkOutline,
      outlineVariant: AppColors.darkOutlineVariant,
      error: AppColors.darkError,
      errorContainer: AppColors.darkErrorContainer,
      onError: AppColors.darkOnError,
      onErrorContainer: AppColors.darkOnErrorContainer,
      inverseSurface: AppColors.darkInverseSurface,
      inversePrimary: AppColors.darkInversePrimary,
      shadow: AppColors.darkShadow,
      scrim: AppColors.darkScrim,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: Brightness.dark,
      textTheme: AppTypography.darkTextTheme,
      scaffoldBackgroundColor: AppColors.darkBackground,
      canvasColor: AppColors.darkSurface,

      // AppBar theme
      appBarTheme: AppBarTheme(
        elevation: AppSpacing.elevationNone,
        scrolledUnderElevation: AppSpacing.elevationLow,
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.darkOnSurface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: AppTypography.titleLarge.copyWith(
          color: AppColors.darkOnSurface,
        ),
        iconTheme: IconThemeData(
          color: AppColors.darkOnSurface,
          size: AppSpacing.iconLg,
        ),
        actionsIconTheme: IconThemeData(
          color: AppColors.darkOnSurface,
          size: AppSpacing.iconLg,
        ),
      ),

      // Card theme
      cardTheme: CardThemeData(
        elevation: AppSpacing.elevationLow,
        shadowColor: AppColors.darkShadow.withValues(alpha: 0.3),
        surfaceTintColor: Colors.transparent,
        color: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.cardBorderRadius,
          side: BorderSide(
            color: AppColors.darkOutlineVariant.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),

      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: AppSpacing.elevationNone,
          shadowColor: Colors.transparent,
          backgroundColor: AppColors.darkPrimary,
          foregroundColor: AppColors.darkOnPrimary,
          surfaceTintColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
          textStyle: AppTypography.buttonText,
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith<Color?>(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.pressed)) {
                return AppColors.darkOnPrimary.withValues(alpha: 0.1);
              }
              if (states.contains(WidgetState.hovered)) {
                return AppColors.darkOnPrimary.withValues(alpha: 0.08);
              }
              return null;
            },
          ),
        ),
      ),

      // Filled button theme
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.onAccent,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
          textStyle: AppTypography.buttonText,
        ),
      ),

      // Outlined button theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.darkPrimary,
          side: BorderSide(
            color: AppColors.darkOutline,
            width: 1.5,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
          textStyle: AppTypography.buttonText,
        ),
      ),

      // Text button theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.darkPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
          textStyle: AppTypography.buttonText,
        ),
      ),

      // Icon button theme
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: AppColors.darkOnSurfaceVariant,
          backgroundColor: Colors.transparent,
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.buttonBorderRadius,
          ),
        ),
      ),

      // Floating action button theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: AppSpacing.elevationMedium,
        focusElevation: AppSpacing.elevationHigh,
        hoverElevation: AppSpacing.elevationMedium,
        highlightElevation: AppSpacing.elevationHigh,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.onAccent,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.fabBorderRadius,
        ),
        extendedTextStyle: AppTypography.buttonText,
        extendedPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.md,
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSurfaceContainer,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.darkOutlineVariant,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.darkOutlineVariant,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.accent,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.darkError,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.darkError,
            width: 2,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          borderSide: BorderSide(
            color: AppColors.darkOutlineVariant.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        labelStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.darkOnSurfaceVariant,
        ),
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.darkOnSurfaceVariant.withValues(alpha: 0.6),
        ),
        errorStyle: AppTypography.bodySmall.copyWith(
          color: AppColors.darkError,
        ),
        floatingLabelStyle: AppTypography.bodySmall.copyWith(
          color: AppColors.accent,
        ),
        prefixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return AppColors.accent;
          }
          return AppColors.darkOnSurfaceVariant;
        }),
        suffixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return AppColors.accent;
          }
          return AppColors.darkOnSurfaceVariant;
        }),
      ),

      // Checkbox theme
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accent;
            }
            return Colors.transparent;
          },
        ),
        checkColor: WidgetStateProperty.all(AppColors.onAccent),
        overlayColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return AppColors.accent.withValues(alpha: 0.1);
            }
            if (states.contains(WidgetState.focused)) {
              return AppColors.accent.withValues(alpha: 0.1);
            }
            return Colors.transparent;
          },
        ),
        side: BorderSide(
          color: AppColors.darkOutline,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        ),
        materialTapTargetSize: MaterialTapTargetSize.padded,
        visualDensity: VisualDensity.compact,
      ),

      // Radio theme
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accent;
            }
            return AppColors.darkOnSurfaceVariant;
          },
        ),
        overlayColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return AppColors.accent.withValues(alpha: 0.1);
            }
            return Colors.transparent;
          },
        ),
        materialTapTargetSize: MaterialTapTargetSize.padded,
        visualDensity: VisualDensity.compact,
      ),

      // Switch theme
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accent;
            }
            return AppColors.darkOutline;
          },
        ),
        trackColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accent.withValues(alpha: 0.5);
            }
            return AppColors.darkOutlineVariant;
          },
        ),
        overlayColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return AppColors.accent.withValues(alpha: 0.1);
            }
            return Colors.transparent;
          },
        ),
        materialTapTargetSize: MaterialTapTargetSize.padded,
      ),

      // Slider theme
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.accent,
        inactiveTrackColor: AppColors.darkOutlineVariant,
        thumbColor: AppColors.accent,
        overlayColor: AppColors.accent.withValues(alpha: 0.1),
        valueIndicatorColor: AppColors.accent,
        valueIndicatorTextStyle: AppTypography.labelSmall.copyWith(
          color: AppColors.onAccent,
        ),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
      ),

      // Chip theme
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.darkSurfaceContainer,
        disabledColor: AppColors.darkSurfaceContainerHighest,
        selectedColor: AppColors.accentContainer,
        secondarySelectedColor: AppColors.accentContainer,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        labelStyle: AppTypography.labelMedium.copyWith(
          color: AppColors.darkOnSurface,
        ),
        secondaryLabelStyle: AppTypography.labelMedium.copyWith(
          color: AppColors.onAccentContainer,
        ),
        brightness: Brightness.dark,
        elevation: AppSpacing.elevationNone,
        pressElevation: AppSpacing.elevationLow,
        shadowColor: AppColors.darkShadow.withValues(alpha: 0.3),
        surfaceTintColor: Colors.transparent,
        side: BorderSide(
          color: AppColors.darkOutlineVariant,
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.chipBorderRadius,
        ),
      ),

      // Divider theme
      dividerTheme: DividerThemeData(
        color: AppColors.darkOutlineVariant,
        thickness: 1,
        space: AppSpacing.md,
        indent: 0,
        endIndent: 0,
      ),

      // List tile theme
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
        ),
        tileColor: Colors.transparent,
        selectedTileColor: AppColors.accentContainer,
        iconColor: AppColors.darkOnSurfaceVariant,
        textColor: AppColors.darkOnSurface,
        titleTextStyle: AppTypography.bodyLarge.copyWith(
          color: AppColors.darkOnSurface,
        ),
        subtitleTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.darkOnSurfaceVariant,
        ),
        leadingAndTrailingTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.darkOnSurfaceVariant,
        ),
        dense: false,
        visualDensity: VisualDensity.standard,
        horizontalTitleGap: AppSpacing.md,
        minVerticalPadding: AppSpacing.sm,
      ),

      // Bottom navigation bar theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        selectedItemColor: AppColors.accent,
        unselectedItemColor: AppColors.darkOnSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        elevation: AppSpacing.elevationMedium,
        selectedLabelStyle: AppTypography.labelSmall,
        unselectedLabelStyle: AppTypography.labelSmall,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
      ),

      // Navigation bar theme (Material 3)
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        indicatorColor: AppColors.accentContainer,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return AppTypography.labelSmall.copyWith(
                color: AppColors.accent,
                fontWeight: FontWeight.w600,
              );
            }
            return AppTypography.labelSmall.copyWith(
              color: AppColors.darkOnSurfaceVariant,
            );
          },
        ),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return IconThemeData(
                color: AppColors.accent,
                size: AppSpacing.iconLg,
              );
            }
            return IconThemeData(
              color: AppColors.darkOnSurfaceVariant,
              size: AppSpacing.iconLg,
            );
          },
        ),
        height: 72,
        elevation: AppSpacing.elevationMedium,
        shadowColor: AppColors.darkShadow.withValues(alpha: 0.3),
        surfaceTintColor: Colors.transparent,
      ),

      // Dialog theme
      dialogTheme: DialogThemeData(
        elevation: AppSpacing.elevationOverlay,
        backgroundColor: AppColors.darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.dialogBorderRadius,
        ),
        titleTextStyle: AppTypography.titleLarge.copyWith(
          color: AppColors.darkOnSurface,
        ),
        contentTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.darkOnSurfaceVariant,
        ),
        alignment: Alignment.center,
      ),

      // Bottom sheet theme
      bottomSheetTheme: BottomSheetThemeData(
        elevation: AppSpacing.elevationOverlay,
        backgroundColor: AppColors.darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.sheetBorderRadius,
        ),
        clipBehavior: Clip.antiAlias,
        constraints: const BoxConstraints(
          maxWidth: double.infinity,
        ),
      ),

      // Snack bar theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkInverseSurface,
        contentTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.darkInverseOnSurface,
        ),
        actionTextColor: AppColors.accent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
        ),
        elevation: AppSpacing.elevationHigh,

      ),

      // Tooltip theme
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.darkInverseSurface,
          borderRadius: AppSpacing.buttonBorderRadius,
        ),
        textStyle: AppTypography.bodySmall.copyWith(
          color: AppColors.darkInverseOnSurface,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        verticalOffset: 8,
        preferBelow: true,
      ),

      // Progress indicator theme
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.accent,
        linearTrackColor: AppColors.darkOutlineVariant,
        circularTrackColor: AppColors.darkOutlineVariant,
        refreshBackgroundColor: AppColors.darkSurfaceContainer,
      ),

      // Tab bar theme
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.accent,
        unselectedLabelColor: AppColors.darkOnSurfaceVariant,
        indicatorColor: AppColors.accent,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: AppTypography.labelLarge,
        unselectedLabelStyle: AppTypography.labelLarge,
        dividerColor: Colors.transparent,
        overlayColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return AppColors.accent.withValues(alpha: 0.08);
            }
            return Colors.transparent;
          },
        ),
      ),

      // Expansion tile theme
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: AppColors.darkSurface,
        collapsedBackgroundColor: AppColors.darkSurface,
        textColor: AppColors.darkOnSurface,
        collapsedTextColor: AppColors.darkOnSurface,
        iconColor: AppColors.darkOnSurfaceVariant,
        collapsedIconColor: AppColors.darkOnSurfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          side: BorderSide(
            color: AppColors.darkOutlineVariant,
            width: 1,
          ),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: AppSpacing.buttonBorderRadius,
          side: BorderSide(
            color: AppColors.darkOutlineVariant,
            width: 1,
          ),
        ),
        childrenPadding: AppSpacing.cardHorizontal,
        tilePadding: AppSpacing.cardHorizontal,
        expandedAlignment: Alignment.centerLeft,
      ),
    );
  }

  static ThemeData get systemTheme {
    // This will be resolved at runtime based on system brightness
    return lightTheme; // Placeholder, actual resolution happens in app
  }
}