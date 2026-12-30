import 'package:material_ui/material_ui.dart';

import '../widgets/app_colors_widget.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    final textTheme = ThemeData.light().textTheme.apply(fontFamily: 'Inter');
    final colorScheme = ColorScheme.fromSeed(seedColor: AppColors.loginPink)
        .copyWith(
          primary: AppColors.loginPink,
          secondary: AppColors.primaryGreen,
          surface: AppColors.loginBackground,
          onSurface: AppColors.primaryText,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.loginBackground,
      fontFamily: 'Inter',
      textTheme: textTheme.apply(
        bodyColor: AppColors.primaryText,
        displayColor: AppColors.primaryText,
      ),
      primaryTextTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.loginBackground,
        foregroundColor: AppColors.primaryGreen,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.loginPink, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
