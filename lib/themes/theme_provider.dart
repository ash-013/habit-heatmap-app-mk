import 'package:flutter/material.dart';
import 'package:habit_tracker/themes/dark_mode.dart';
import 'package:habit_tracker/themes/light_theme.dart';

class ThemeProvider extends ChangeNotifier {
  // Use a boolean to track dark mode state
  bool _isDarkMode = false;

  // Getter for dark mode state
  bool get isDarkMode => _isDarkMode;

  // Return the appropriate theme based on the boolean
  ThemeData get themeData => _isDarkMode ? darkTheme : lightTheme;

  // Toggle between light and dark mode
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}
