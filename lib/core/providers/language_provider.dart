import 'package:flutter/material.dart';
import 'package:chat_app/core/localization/app_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  bool _isArabic = true;

  bool get isArabic => _isArabic;

  // Load language preference from SharedPreferences
  Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    _isArabic = prefs.getBool('isArabic') ?? true; // Default to Arabic
    AppStrings.updateLanguage(_isArabic);
    notifyListeners();
  }

  // Save language preference to SharedPreferences
  Future<void> _saveLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isArabic', _isArabic);
  }

  void toggleLanguage() {
    _isArabic = !_isArabic;
    AppStrings.updateLanguage(_isArabic);
    _saveLanguage(); // Save when changed
    notifyListeners();
  }

  void setLanguage(bool isArabic) {
    _isArabic = isArabic;
    AppStrings.updateLanguage(_isArabic);
    _saveLanguage(); // Save when changed
    notifyListeners();
  }
}
