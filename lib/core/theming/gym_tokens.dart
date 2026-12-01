import 'package:flutter/material.dart';

/// الجوهر البصري لعالم "اللوحة الحية".
///
/// كل قيمة هنا دور دلالي، لا لون أو حجم عشوائي. الشاشات تقرأ الدور،
/// والدور وحده يقرر القيمة في الوضع الداكن أو الفاتح.
abstract final class GymTokens {
  // أرضية اللوحة وسطوحها
  static const Color ground = Color(0xFF121A1C);
  static const Color surface = Color(0xFF1B2628);
  static const Color surfaceHigh = Color(0xFF243234);
  static const Color outline = Color(0xFF3A4B4D);
  static const Color foreground = Color(0xFFF2F5F3);
  static const Color muted = Color(0xFFA9BDB8);

  // أدوار الحالة
  static const Color action = Color(0xFFF2B544);
  static const Color onAction = Color(0xFF241A05);
  static const Color verified = Color(0xFF6FD6A0);
  static const Color expired = Color(0xFFFF7A6B);

  // نسخة فاتحة من نفس الأدوار (ليست عكساً آلياً)
  static const Color lightGround = Color(0xFFF4F6F2);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceHigh = Color(0xFFE8EEE9);
  static const Color lightOutline = Color(0xFFC6D3CD);
  static const Color lightForeground = Color(0xFF14201F);
  static const Color lightMuted = Color(0xFF4C615C);
  static const Color lightAction = Color(0xFF8A5A00);
  static const Color lightOnAction = Color(0xFFFFFFFF);
  static const Color lightVerified = Color(0xFF146B46);
  static const Color lightExpired = Color(0xFFB23024);

  // المسافات: تجميع ضيق، فصل سخي
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 12;
  static const double spaceLg = 16;
  static const double spaceXl = 24;
  static const double spaceXxl = 32;

  // الأشكال
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double stroke = 1;

  // اللمس والحركة
  static const double minTouchTarget = 48;
  static const Duration motionFast = Duration(milliseconds: 150);
  static const Duration motionMedium = Duration(milliseconds: 250);

  static const String fontFamily = 'Noto Sans Arabic';
}

/// نغمات الحالة المستخدمة في كل المكوّنات.
enum GymTone { neutral, action, verified, expired }

extension GymToneX on GymTone {
  Color color(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return switch (this) {
      GymTone.neutral => c.outline,
      GymTone.action => c.primary,
      GymTone.verified => c.secondary,
      GymTone.expired => c.error,
    };
  }
}

/// ثيم Material 3 يحمل عالم اللوحة الحية.
abstract final class GymTheme {
  static ThemeData get dark => _build(
    brightness: Brightness.dark,
    ground: GymTokens.ground,
    surface: GymTokens.surface,
    surfaceHigh: GymTokens.surfaceHigh,
    outline: GymTokens.outline,
    foreground: GymTokens.foreground,
    muted: GymTokens.muted,
    action: GymTokens.action,
    onAction: GymTokens.onAction,
    verified: GymTokens.verified,
    expired: GymTokens.expired,
  );

  static ThemeData get light => _build(
    brightness: Brightness.light,
    ground: GymTokens.lightGround,
    surface: GymTokens.lightSurface,
    surfaceHigh: GymTokens.lightSurfaceHigh,
    outline: GymTokens.lightOutline,
    foreground: GymTokens.lightForeground,
    muted: GymTokens.lightMuted,
    action: GymTokens.lightAction,
    onAction: GymTokens.lightOnAction,
    verified: GymTokens.lightVerified,
    expired: GymTokens.lightExpired,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color ground,
    required Color surface,
    required Color surfaceHigh,
    required Color outline,
    required Color foreground,
    required Color muted,
    required Color action,
    required Color onAction,
    required Color verified,
    required Color expired,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: action,
      onPrimary: onAction,
      secondary: verified,
      onSecondary: onAction,
      tertiary: action,
      onTertiary: onAction,
      error: expired,
      onError: onAction,
      surface: surface,
      onSurface: foreground,
      surfaceContainerHighest: surfaceHigh,
      onSurfaceVariant: muted,
      outline: outline,
      outlineVariant: outline.withValues(alpha: 0.5),
      inverseSurface: foreground,
      onInverseSurface: ground,
      shadow: Colors.black,
      scrim: Colors.black54,
    );

    final text =
        TextTheme(
          displayLarge: const TextStyle(
            fontSize: 64,
            height: 1.05,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.02,
          ),
          headlineMedium: const TextStyle(
            fontSize: 32,
            height: 1.15,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.02,
          ),
          titleLarge: const TextStyle(
            fontSize: 20,
            height: 1.3,
            fontWeight: FontWeight.w700,
          ),
          titleMedium: const TextStyle(
            fontSize: 16,
            height: 1.4,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: const TextStyle(fontSize: 16, height: 1.5),
          bodyMedium: const TextStyle(fontSize: 14, height: 1.5),
          labelLarge: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          labelMedium: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          labelSmall: const TextStyle(fontSize: 11, height: 1.4),
        ).apply(
          fontFamily: GymTokens.fontFamily,
          bodyColor: foreground,
          displayColor: foreground,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: ground,
      canvasColor: ground,
      textTheme: text,
      splashFactory: InkSparkle.splashFactory,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(
            GymTokens.minTouchTarget,
            GymTokens.minTouchTarget,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GymTokens.radiusSm),
          ),
          textStyle: text.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(
            GymTokens.minTouchTarget,
            GymTokens.minTouchTarget,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: action.withValues(alpha: 0.22),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.labelMedium?.copyWith(
            color: states.contains(WidgetState.selected) ? foreground : muted,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: surface,
        selectedIconTheme: IconThemeData(color: action, size: 24),
        unselectedIconTheme: IconThemeData(color: muted, size: 24),
        selectedLabelTextStyle: text.labelMedium?.copyWith(color: foreground),
        unselectedLabelTextStyle: text.labelMedium?.copyWith(color: muted),
      ),
      dividerTheme: DividerThemeData(
        color: outline.withValues(alpha: 0.6),
        thickness: GymTokens.stroke,
        space: GymTokens.spaceMd,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceHigh,
        contentTextStyle: text.bodyMedium?.copyWith(color: foreground),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GymTokens.radiusSm),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceHigh,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: GymTokens.spaceMd,
          vertical: GymTokens.spaceMd,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GymTokens.radiusSm),
          borderSide: BorderSide(color: outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GymTokens.radiusSm),
          borderSide: BorderSide(color: outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GymTokens.radiusSm),
          borderSide: BorderSide(color: action, width: 2),
        ),
        labelStyle: text.bodyMedium?.copyWith(color: muted),
        hintStyle: text.bodyMedium?.copyWith(color: muted),
      ),
    );
  }
}
