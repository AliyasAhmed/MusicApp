import 'package:flutter/material.dart';
import 'package:music_app/theme/dark_mode.dart';
import 'package:music_app/theme/light_mode.dart';

class ThemeProvider extends ChangeNotifier {
  // ! initially, light mode

  ThemeData _themeData = lightMode;

  // get theme

  ThemeData get themeData => _themeData;
  // is dark mode

  bool get isDarkMode => _themeData == darkMode;

  //! setTheme

  set themeData(ThemeData newTheme) {
    _themeData = newTheme;
    notifyListeners();
  }
  //! togle theme

  void toggleTheme() {
    if (_themeData == lightMode) {
      themeData = darkMode;
    } else {
      themeData = lightMode;
    }
  }
}
