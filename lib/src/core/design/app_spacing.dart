import 'package:flutter/material.dart';

/// Study Mode spacing system
/// Based on 4dp baseline grid with consistent scale
class AppSpacing {
  // Base unit: 4dp
  static const double _baseUnit = 4.0;

  // Spacing scale
  static const double xs = _baseUnit * 1; // 4dp
  static const double sm = _baseUnit * 2; // 8dp
  static const double md = _baseUnit * 3; // 12dp
  static const double lg = _baseUnit * 4; // 16dp
  static const double xl = _baseUnit * 5; // 20dp
  static const double xxl = _baseUnit * 6; // 24dp
  static const double xxxl = _baseUnit * 8; // 32dp
  static const double huge = _baseUnit * 12; // 48dp
  static const double massive = _baseUnit * 16; // 64dp

  // Semantic spacing
  static const double screenPadding = lg; // 16dp
  static const double cardPadding = lg; // 16dp
  static const double cardGap = md; // 12dp
  static const double sectionGap = xl; // 20dp
  static const double componentGap = md; // 12dp
  static const double inlineGap = sm; // 8dp
  static const double tightGap = xs; // 4dp

  // Border radius
  static const double radiusXs = _baseUnit * 1; // 4dp
  static const double radiusSm = _baseUnit * 2; // 8dp
  static const double radiusMd = _baseUnit * 3; // 12dp
  static const double radiusLg = _baseUnit * 4; // 16dp
  static const double radiusXl = _baseUnit * 6; // 24dp
  static const double radiusFull = 9999.0;

  // Semantic border radius
  static const double cardRadius = radiusLg; // 16dp
  static const double buttonRadius = radiusMd; // 12dp
  static const double chipRadius = radiusFull; // Full
  static const double dialogRadius = radiusXl; // 24dp
  static const double sheetRadius = radiusXl; // 24dp
  static const double fabRadius = radiusFull; // Full

  // Elevation
  static const double elevationNone = 0;
  static const double elevationLow = 1;
  static const double elevationMedium = 3;
  static const double elevationHigh = 6;
  static const double elevationOverlay = 8;

  // Icon sizes
  static const double iconXs = 12;
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;
  static const double iconXl = 32;
  static const double iconXxl = 48;

  // Touch target minimum
  static const double minTouchTarget = 48;

  // Animation durations
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationNormal = Duration(milliseconds: 250);
  static const Duration durationSlow = Duration(milliseconds: 350);
  static const Duration durationPage = Duration(milliseconds: 400);

  // Common EdgeInsets
  static const EdgeInsets screenHorizontal = EdgeInsets.symmetric(horizontal: screenPadding);
  static const EdgeInsets screenVertical = EdgeInsets.symmetric(vertical: screenPadding);
  static const EdgeInsets screenAll = EdgeInsets.all(screenPadding);
  static const EdgeInsets cardAll = EdgeInsets.all(cardPadding);
  static const EdgeInsets cardHorizontal = EdgeInsets.symmetric(horizontal: cardPadding);
  static const EdgeInsets cardVertical = EdgeInsets.symmetric(vertical: cardPadding);
  static const EdgeInsets sectionVertical = EdgeInsets.symmetric(vertical: sectionGap / 2);
  static const EdgeInsets inlineHorizontal = EdgeInsets.symmetric(horizontal: inlineGap);
  static const EdgeInsets inlineVertical = EdgeInsets.symmetric(vertical: inlineGap);

  // BorderRadius objects
  static const BorderRadius cardBorderRadius = BorderRadius.all(Radius.circular(cardRadius));
  static const BorderRadius buttonBorderRadius = BorderRadius.all(Radius.circular(buttonRadius));
  static const BorderRadius chipBorderRadius = BorderRadius.all(Radius.circular(chipRadius));
  static const BorderRadius dialogBorderRadius = BorderRadius.all(Radius.circular(dialogRadius));
  static const BorderRadius sheetBorderRadius = BorderRadius.vertical(top: Radius.circular(sheetRadius));
  static const BorderRadius fabBorderRadius = BorderRadius.all(Radius.circular(fabRadius));
}