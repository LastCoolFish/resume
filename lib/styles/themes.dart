import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:resume/styles/colors.dart';
import 'package:resume/styles/sizes.dart';

class AppTheme {
  static final ThemeData darkTheme = _build(
    const ColorScheme.dark(
      surface: Color(0xff000000),
      surfaceContainer: Color(0xff1f150c),
      surfaceContainerLow: Color(0xff130c06),
      surfaceContainerHigh: Color(0xff412d15),
      surfaceContainerHighest: Color(0xff412d15),
      primary: Color(0xffe1dcc9),
      onPrimary: Color(0xff1f150c),
      secondaryContainer: Color(0xff412d15),
      onSecondaryContainer: Color(0xffe1dcc9),
      onSurface: Color(0xffe1dcc9),
      onSurfaceVariant: Color(0xffbdb4a1),
      outline: Color(0xffe1dcc9),
      outlineVariant: Color(0xff412d15),
      shadow: Color(0x66000000),
    ),
  );
  static ThemeData liteTheme = _build(
    ColorScheme.light(
      surface: LightColors.surface,
      surfaceContainer: LightColors.surfaceContainer,
      surfaceContainerLow: LightColors.surfaceContainerLow,
      primary: LightColors.primary,
      onPrimary: LightColors.onPrimary,
      secondaryContainer: LightColors.tagBackground,
      onSecondaryContainer: LightColors.tagText,
      onSurface: LightColors.outline,
      onSurfaceVariant: LightColors.onSurfaceVariant,
      outline: LightColors.outline,
      outlineVariant: LightColors.outlineVariant,
      shadow: LightColors.shadow,
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(useMaterial3: true, colorScheme: scheme);

    // Основной текст — Source Sans 3 с комфортным межстрочным интервалом.
    final textTheme = GoogleFonts.sourceSans3TextTheme(base.textTheme).copyWith(
      bodyMedium: GoogleFonts.sourceSans3(
        color: scheme.outline,
        fontSize: AppSizes.baseTextSize,
        height: AppSizes.bodyLineHeight,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      textTheme: textTheme,
      dividerColor: scheme.outlineVariant,
    );
  }
}

/// Стили заголовков (Merriweather). Цвет по умолчанию берётся из темы.
class AppTextStyles {
  static TextStyle heading(
    BuildContext context, {
    double size = AppSizes.chapterHeaderTextSize,
    Color? color,
    double height = 1.3,
  }) {
    return GoogleFonts.merriweather(
      fontSize: size,
      fontWeight: FontWeight.w700,
      height: height,
      color: color ?? Theme.of(context).colorScheme.outline,
    );
  }
}
