import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_theme.dart';
import 'natorix_colors.dart';
import 'theme_settings.dart';

final sharedPrefsProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Override sharedPrefsProvider in main().');
});

final themeSettingsProvider = NotifierProvider<ThemeSettingsController, ThemeSettings>(
  ThemeSettingsController.new,
);

class ThemeSettingsController extends Notifier<ThemeSettings> {
  static const _storageKey = 'natorix.theme.settings';
  static const _legacyUserAgent = 'Natorix/1.0 (Flutter)';
  static const _defaultUserAgent = 'Natorix/1.0';

  @override
  ThemeSettings build() {
    final prefs = ref.watch(sharedPrefsProvider);
    final raw = prefs.getString(_storageKey);
    final loaded = raw == null ? ThemeSettings.defaults() : ThemeSettings.fromJson(raw);
    final normalized = _normalizeLegacyUserAgent(loaded);

    if (normalized.defaultUserAgent != loaded.defaultUserAgent) {
      Future<void>(() => prefs.setString(_storageKey, normalized.toJson()));
    }

    return normalized;
  }

  ThemeSettings _normalizeLegacyUserAgent(ThemeSettings settings) {
    if (settings.defaultUserAgent == _legacyUserAgent) {
      return settings.copyWith(defaultUserAgent: _defaultUserAgent);
    }
    return settings;
  }

  Future<void> update(ThemeSettings settings) async {
    state = settings;
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setString(_storageKey, settings.toJson());
  }

  Future<void> setThemeMode(NatorixThemeMode mode) async {
    await update(state.copyWith(mode: mode));
  }

  Future<void> setAmoled(bool enabled) async {
    await update(state.copyWith(useAmoled: enabled));
  }

  Future<void> setCustomSeed(bool enabled) async {
    await update(state.copyWith(useCustomSeed: enabled));
  }

  Future<void> setSeedColor(Color color) async {
    await update(state.copyWith(seedColorValue: color.toARGB32()));
  }

  Future<void> setMascotAnimations(bool enabled) async {
    await update(state.copyWith(mascotAnimations: enabled));
  }

  Future<void> setEditorFontSize(double value) async {
    await update(state.copyWith(editorFontSize: value.clamp(11, 18)));
  }

  Future<void> setWrapLines(bool value) async {
    await update(state.copyWith(wrapLines: value));
  }

  Future<void> setTimeoutSeconds(int value) async {
    await update(state.copyWith(defaultTimeoutSeconds: value.clamp(5, 120)));
  }

  Future<void> setFollowRedirects(bool value) async {
    await update(state.copyWith(followRedirects: value));
  }

  Future<void> setVerifySsl(bool value) async {
    await update(state.copyWith(verifySsl: value));
  }

  Future<void> setUserAgent(String value) async {
    await update(state.copyWith(defaultUserAgent: value.trim()));
  }
}

final lightThemeProvider = Provider<ThemeData>((ref) {
  final settings = ref.watch(themeSettingsProvider);
  return buildNatorixTheme(
    brightness: Brightness.light,
    seed: settings.useCustomSeed ? settings.seedColor : NatorixColors.cyberTeal,
    useAmoled: false,
    useCustomSeed: settings.useCustomSeed,
  );
});

final darkThemeProvider = Provider<ThemeData>((ref) {
  final settings = ref.watch(themeSettingsProvider);
  return buildNatorixTheme(
    brightness: Brightness.dark,
    seed: settings.useCustomSeed ? settings.seedColor : NatorixColors.cyberTeal,
    useAmoled: settings.useAmoled,
    useCustomSeed: settings.useCustomSeed,
  );
});

final materialThemeModeProvider = Provider<ThemeMode>((ref) {
  return switch (ref.watch(themeSettingsProvider).mode) {
    NatorixThemeMode.light => ThemeMode.light,
    NatorixThemeMode.dark => ThemeMode.dark,
    NatorixThemeMode.system => ThemeMode.system,
  };
});
