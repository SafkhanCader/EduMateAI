import 'package:flutter/material.dart';

/// Holds the current [ThemeMode] and notifies listeners when it changes.
class ThemeController extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.light;

  ThemeMode get mode => _mode;

  void setDark(bool isDark) {
    _mode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  /// Convenience toggle if you ever need it.
  void toggle() => setDark(_mode == ThemeMode.light);
}
