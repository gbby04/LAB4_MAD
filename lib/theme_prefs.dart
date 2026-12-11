// FINAL TASK: remember the Light/Dark theme between app runs.
// FlutterSecureStorage keeps the value encrypted. On Android the
// encryption key lives in the Android Keystore, so other apps (and
// someone reading the app's files) cannot read or change it.
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  ThemePrefs._();

  /// The key of the encrypted key-value pair.
  static const key = 'app_theme_mode';

  static const _storage = FlutterSecureStorage();

  /// Reads the saved theme. Nothing saved yet (first run) = dark,
  /// the StyleTS default.
  static Future<ThemeMode> loadThemeMode() async {
    try {
      final value = await _storage.read(key: key); // 'dark' or 'light'
      return value == 'light' ? ThemeMode.light : ThemeMode.dark;
    } catch (e) {
      // Storage not available (e.g. a corrupted Keystore entry): use dark.
      debugPrint('ThemePrefs.loadThemeMode failed: $e');
      return ThemeMode.dark;
    }
  }

  /// Saves the theme as 'dark' or 'light'.
  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(key: key, value: isDarkMode ? 'dark' : 'light');
    } catch (e) {
      debugPrint('ThemePrefs.saveThemeMode failed: $e');
    }
  }
}
