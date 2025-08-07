import 'package:flutter/material.dart';
import 'app_theme.dart';

enum ThemeType {
  light,
  dark,
  blue,
  orange,
  purple,
}

class ThemeProvider extends ChangeNotifier {
  ThemeType _currentTheme = ThemeType.light;

  ThemeType get currentTheme => _currentTheme;

  ThemeData get theme {
    switch (_currentTheme) {
      case ThemeType.light:
        return AppTheme.lightTheme;
      case ThemeType.dark:
        return AppTheme.darkTheme;
      case ThemeType.blue:
        return AppTheme.blueTheme;
      case ThemeType.orange:
        return AppTheme.orangeTheme;
      case ThemeType.purple:
        return AppTheme.purpleTheme;
    }
  }

  bool get isDarkMode => _currentTheme == ThemeType.dark;

  void setTheme(ThemeType themeType) {
    _currentTheme = themeType;
    notifyListeners();
  }

  void toggleTheme() {
    _currentTheme =
        _currentTheme == ThemeType.light ? ThemeType.dark : ThemeType.light;
    notifyListeners();
  }

  String getThemeName(ThemeType themeType) {
    switch (themeType) {
      case ThemeType.light:
        return 'Light';
      case ThemeType.dark:
        return 'Dark';
      case ThemeType.blue:
        return 'Blue';
      case ThemeType.orange:
        return 'Orange';
      case ThemeType.purple:
        return 'Purple';
    }
  }

  IconData getThemeIcon(ThemeType themeType) {
    switch (themeType) {
      case ThemeType.light:
        return Icons.wb_sunny;
      case ThemeType.dark:
        return Icons.nightlight_round;
      case ThemeType.blue:
        return Icons.water_drop;
      case ThemeType.orange:
        return Icons.local_fire_department;
      case ThemeType.purple:
        return Icons.palette;
    }
  }

  Color getThemeColor(ThemeType themeType) {
    switch (themeType) {
      case ThemeType.light:
        return AppTheme.primaryGreen;
      case ThemeType.dark:
        return AppTheme.primaryGreenLight;
      case ThemeType.blue:
        return AppTheme.secondaryBlue;
      case ThemeType.orange:
        return AppTheme.secondaryOrange;
      case ThemeType.purple:
        return const Color(0xFF9C27B0);
    }
  }
}
