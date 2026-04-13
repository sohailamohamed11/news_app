import 'package:flutter/material.dart';

class AppConfigProvider extends ChangeNotifier {
  ThemeMode appTheme = ThemeMode.dark;
  String locale = "en";

  void changeTheme(ThemeMode newTheme) {
    if (newTheme == appTheme) return;

    appTheme = newTheme;
    notifyListeners();
  }

  bool isDark() => appTheme == ThemeMode.dark;
  bool isEn() => locale == 'en';


  void changeLocale(String newLocale) {
    if (newLocale == locale) return;

    locale = newLocale;
    notifyListeners();
  }
}
