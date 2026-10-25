import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color background = Color(0xff0B0E11);
  static const Color surface = Color(0xff12171C);
  static const Color border = Color(0xff1F2830);
  static const Color borderStrong = Color(0xff2C3844);

  static const Color heading = Color(0xffF2F5F8);
  static const Color text = Color(0xffD7DEE5);
  static const Color body = Color(0xffA3AFBC);
  static const Color muted = Color(0xff8A97A5);

  static const Color accent = Color(0xff7EE787);
  static const Color accentHover = Color(0xffB4F5BB);
  static const Color amber = Color(0xffF2CC60);
}

abstract final class AppFonts {
  static const String sans = 'Inter';
  static const String mono = 'JetBrainsMono';
}

abstract final class AppLayout {
  static const double maxContentWidth = 1160;
  static const double gutter = 24;

  /// Below this width the navbar collapses into a menu and the hero stacks.
  static const double compact = 880;
}

abstract final class AppText {
  static const TextStyle mono = TextStyle(
    fontFamily: AppFonts.mono,
    fontSize: 14,
    height: 1.5,
    color: AppColors.text,
  );

  static const TextStyle body = TextStyle(
    fontFamily: AppFonts.sans,
    fontSize: 15,
    height: 1.55,
    color: AppColors.body,
  );

  static const TextStyle sectionLabel = TextStyle(
    fontFamily: AppFonts.mono,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
  );
}

ThemeData buildAppTheme() {
  final colorScheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.accent,
        brightness: Brightness.dark,
      ).copyWith(
        primary: AppColors.accent,
        onPrimary: AppColors.background,
        surface: AppColors.background,
        onSurface: AppColors.text,
        outline: AppColors.border,
      );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: colorScheme,
    fontFamily: AppFonts.sans,
    scaffoldBackgroundColor: AppColors.background,
    canvasColor: AppColors.background,
    splashFactory: NoSplash.splashFactory,
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.accent,
      selectionColor: AppColors.accent.withValues(alpha: 0.3),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.borderStrong),
        borderRadius: BorderRadius.circular(6),
      ),
      textStyle: AppText.mono.copyWith(fontSize: 12),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.surface,
      contentTextStyle: AppText.mono.copyWith(color: AppColors.accent),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.borderStrong),
        borderRadius: BorderRadius.circular(6),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: AppColors.surface,
      textStyle: AppText.mono,
      labelTextStyle: const WidgetStatePropertyAll(AppText.mono),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStatePropertyAll(AppColors.borderStrong),
    ),
  );
}
