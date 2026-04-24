import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _boxName = 'settings';
  static const String _isDarkModeKey = 'isDarkMode';

  final Box<dynamic> _box = Hive.box<dynamic>(_boxName);
  bool _isDarkMode = false;

  ThemeProvider() {
    final dynamic savedTheme = _box.get(_isDarkModeKey, defaultValue: false);
    _isDarkMode = savedTheme is bool ? savedTheme : false;
  }

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  Future<void> setDarkMode(bool value) async {
    if (_isDarkMode == value) {
      return;
    }

    _isDarkMode = value;
    notifyListeners();
    await _box.put(_isDarkModeKey, value);
  }
}
