import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_colors.dart';

class ThemeProvider with ChangeNotifier {
  bool isLightTheme;
  ThemeProvider({required this.isLightTheme});

  /// STATUS + NAV BAR
  void getCurrentNavigationBarColor() {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness:
        isLightTheme ? Brightness.dark : Brightness.light,
        systemNavigationBarColor:
        isLightTheme ? AppColors.backgroundLight : AppColors.backgroundDark,
        systemNavigationBarIconBrightness:
        isLightTheme ? Brightness.dark : Brightness.light,
      ),
    );
  }

  /// THEME TOGGLE
  Future<void> toggleThemeData() async {
    final prefs = await SharedPreferences.getInstance();
    isLightTheme = !isLightTheme;
    await prefs.setBool('themeMode', isLightTheme);
    getCurrentNavigationBarColor();
    notifyListeners();
  }

  /// MATERIAL THEME
  ThemeData themeData() {
    return ThemeData(
      useMaterial3: true,
      brightness: isLightTheme ? Brightness.light : Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: isLightTheme
          ? AppColors.backgroundLight
          : AppColors.backgroundDark,
      textTheme: Typography.englishLike2018.apply(
        fontSizeFactor: 1.sp,
        bodyColor:
        isLightTheme ? AppColors.textLight : AppColors.textDark,
        displayColor:
        isLightTheme ? AppColors.textLight : AppColors.textDark,
      ),
      appBarTheme: AppBarTheme(
        surfaceTintColor: Colors.transparent,
        backgroundColor: isLightTheme
            ? AppColors.backgroundLight
            : AppColors.backgroundDark,
        foregroundColor:
        isLightTheme ? AppColors.textLight : AppColors.textDark,
      ),
    );
  }

  /// CUSTOM COLORS (UI uchun)
  AppThemeMode themeMode() {
    return AppThemeMode(
      cardColor:
      isLightTheme ? AppColors.borderLight : AppColors.borderDark,
      textColor:
      isLightTheme ? AppColors.textLight : AppColors.textDark,
      secondaryText:
      isLightTheme ? AppColors.secondaryLight : AppColors.secondaryDark,
      accent:
      isLightTheme ? AppColors.accentLight : AppColors.accentDark,
    );
  }
}
class AppThemeMode {
  final Color cardColor;
  final Color textColor;
  final Color secondaryText;
  final Color accent;

  AppThemeMode({
    required this.cardColor,
    required this.textColor,
    required this.secondaryText,
    required this.accent,
  });
}
