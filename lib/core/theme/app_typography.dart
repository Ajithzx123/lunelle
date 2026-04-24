import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  AppTypography._();

  static TextTheme get textTheme => GoogleFonts.interTextTheme(
    const TextTheme(
      // 🔹 Display (Hero text)
      displayLarge: TextStyle(fontSize: 42, fontWeight: FontWeight.w700, height: 1.1),
      displayMedium: TextStyle(fontSize: 36, fontWeight: FontWeight.w700, height: 1.1),
      displaySmall: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, height: 1.1),

      // 🔹 Headlines (Section titles)
      headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, height: 1.2),
      headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, height: 1.2),
      headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, height: 1.3),

      // 🔹 Titles (Card / UI elements)
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, height: 1.4),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4),
      titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, height: 1.4),

      // 🔹 Body (Reading text)
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, height: 1.5),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, height: 1.5),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, height: 1.5),

      // 🔹 Labels (Buttons & Metadata)
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, height: 1.3),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, height: 1.2),
      labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, height: 1.2),
    ),
  );

  // 🔹 Custom style for metrics
  static const TextStyle metric = TextStyle(fontSize: 22, fontWeight: FontWeight.w600, height: 1.1);
}

extension AppTypographyExtension on TextTheme {
  TextStyle get greeting => displaySmall!;
  TextStyle get sectionTitle => headlineSmall!;
  TextStyle get cardTitle => titleMedium!;
  TextStyle get insightMessage => bodyLarge!;
  TextStyle get supportingText => bodySmall!;
  TextStyle get metric => AppTypography.metric;
}

extension BuildContextTypographyExtension on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
}
