import 'package:material_ui/material_ui.dart';

import '../shared/theme/app_colors.dart';

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.raspberry,
      primary: AppColors.raspberry,
      surface: AppColors.background,
      onSurface: AppColors.ink,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(fontSize: 14, color: AppColors.ink),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
    ),
  );
}
