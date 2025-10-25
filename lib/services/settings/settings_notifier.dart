import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_settings.dart';

const _storeSettingsName = 'app_theme';

class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier() : super(AppSettings.fromJson({})) {
    _loadSettings();
  }

  void _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_storeSettingsName);

    state = AppSettings.fromString(saved);
  }

  void toggleTheme() async {
    state = AppSettings(
      theme: state.theme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
      lang: state.lang,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storeSettingsName, state.toString());
  }
}

final settingsNotifierProvider =
    StateNotifierProvider<SettingsNotifier, AppSettings>((ref) {
      return SettingsNotifier();
    });
