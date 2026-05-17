import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;

  void addTheme(bool value) {
    _isDark = value;
    notifyListeners();
  }

  bool getTheme() => _isDark;
}
