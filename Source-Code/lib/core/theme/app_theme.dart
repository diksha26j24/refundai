import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Semantic colors that complement the Material 3 ColorScheme.
class RefundiaColors extends ThemeExtension<RefundiaColors> {
  const RefundiaColors({
    required this.success,
    required this.successContainer,
    required this.warning,
  });

  final Color success;
  final Color successContainer;
  final Color warning;

  static const RefundiaColors light = RefundiaColors(
    success: AppColors.lightSuccess,
    successContainer: AppColors.lightSuccessContainer,
    warning: AppColors.amberAccent,
  );

  static const RefundiaColors dark = RefundiaColors(
    success: AppColors.darkSuccess,
    successContainer: AppColors.darkSuccessContainer,
    warning: Color(0xFFFBBF24),
  );

  @override
  RefundiaColors copyWith({
    Color? success,
    Color? successContainer,
    Color? warning,
  }) {
    return RefundiaColors(
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
    );
  }

  @override
  RefundiaColors lerp(ThemeExtension<RefundiaColors>? other, double t) {
    if (other is! RefundiaColors) return this;
    return RefundiaColors(
      success: Color.lerp(success, other.success, t) ?? success,
      successContainer:
          Color.lerp(successContainer, other.successContainer, t) ??
          successContainer,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
    );
  }
}

/// Material 3 light and dark theme builders for Refundia.
abstract final class AppTheme {
  static ThemeData light() {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      secondary: AppColors.amberAccent,
      brightness: Brightness.light,
      surface: AppColors.lightSurface,
    );
    return _buildTheme(
      scheme: scheme,
      scaffoldBackground: AppColors.lightSurface,
      cardColor: AppColors.lightCard,
      inkColor: AppColors.lightInk,
      extension: RefundiaColors.light,
    );
  }

  static ThemeData dark() {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      secondary: const Color(0xFFFBBF24),
      brightness: Brightness.dark,
      surface: AppColors.darkSurface,
    );
    return _buildTheme(
      scheme: scheme,
      scaffoldBackground: AppColors.darkSurface,
      cardColor: AppColors.darkCard,
      inkColor: AppColors.darkInk,
      extension: RefundiaColors.dark,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme scheme,
    required Color scaffoldBackground,
    required Color cardColor,
    required Color inkColor,
    required RefundiaColors extension,
  }) {
    final TextTheme baseText = ThemeData(
      brightness: scheme.brightness,
      useMaterial3: true,
    ).textTheme;

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffoldBackground,
      extensions: <ThemeExtension<dynamic>>[extension],
      textTheme: baseText
          .apply(bodyColor: inkColor, displayColor: inkColor)
          .copyWith(
            headlineSmall: baseText.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: inkColor,
            ),
            titleLarge: baseText.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: inkColor,
            ),
            titleMedium: baseText.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: inkColor,
            ),
            bodyMedium: baseText.bodyMedium?.copyWith(
              height: 1.45,
              color: inkColor,
            ),
            bodyLarge: baseText.bodyLarge?.copyWith(
              height: 1.5,
              color: inkColor,
            ),
          ),
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBackground,
        foregroundColor: inkColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.65)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardColor,
        indicatorColor: scheme.primaryContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        height: 72,
      ),
    );
  }
}
