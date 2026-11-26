import 'package:flutter/material.dart';

import 'natorix_colors.dart';

ThemeData buildNatorixTheme({
  required Brightness brightness,
  required Color seed,
  required bool useAmoled,
  required bool useCustomSeed,
}) {
  final bool dark = brightness == Brightness.dark;

  final ColorScheme scheme = useCustomSeed
      ? ColorScheme.fromSeed(seedColor: seed, brightness: brightness)
      : _brandScheme(brightness: brightness, useAmoled: useAmoled);

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: dark ? scheme.surfaceContainer : scheme.surfaceContainerHighest,
    ),
    chipTheme: ChipThemeData.fromDefaults(
      secondaryColor: scheme.primary,
      brightness: brightness,
      labelStyle: TextStyle(color: scheme.onSurface),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
    ),
  );
}

ColorScheme _brandScheme({required Brightness brightness, required bool useAmoled}) {
  if (brightness == Brightness.light) {
    return ColorScheme.fromSeed(
      seedColor: NatorixColors.lightPrimary,
      brightness: Brightness.light,
    ).copyWith(
      primary: NatorixColors.lightPrimary,
      secondary: NatorixColors.deepIndigoSlate,
      tertiary: NatorixColors.lightGold,
      surface: NatorixColors.lightCanvas,
      onSurface: NatorixColors.lightText,
      surfaceContainerHighest: NatorixColors.lightCard,
    );
  }

  return ColorScheme.fromSeed(
    seedColor: NatorixColors.cyberTeal,
    brightness: Brightness.dark,
  ).copyWith(
    primary: NatorixColors.cyberTeal,
    secondary: NatorixColors.deepIndigoSlate,
    tertiary: NatorixColors.mutedGold,
    surface: useAmoled ? NatorixColors.amoled : NatorixColors.darkCanvas,
    onSurface: NatorixColors.darkText,
    surfaceContainerHighest: useAmoled ? const Color(0xFF101317) : NatorixColors.darkCard,
    outlineVariant: const Color(0xFF1E8B80),
  );
}
