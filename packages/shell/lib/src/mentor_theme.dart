import 'package:material_ui/material_ui.dart';

import 'mentor_colors.dart';

abstract final class MentorTheme {
  static ThemeData get data {
    const TextStyle body = TextStyle(
      fontSize: 17,
      height: 22 / 17,
      fontWeight: FontWeight.w400,
      color: Colors.black,
    );
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: MentorColors.background,
      colorScheme: const ColorScheme.light(
        primary: MentorColors.ink,
        onPrimary: Colors.white,
        surface: Colors.white,
        onSurface: Colors.black,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 24,
          height: 1.2,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        titleMedium: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        bodyLarge: body,
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.2,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
        labelSmall: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.24,
          color: MentorColors.muted,
        ),
      ),
    );
  }
}
