import 'dart:convert';

import 'package:flutter/material.dart';

enum NatorixThemeMode { light, dark, system }

@immutable
class ThemeSettings {
  const ThemeSettings({
    required this.mode,
    required this.useAmoled,
    required this.useCustomSeed,
    required this.seedColorValue,
    required this.mascotAnimations,
    required this.editorFontSize,
    required this.wrapLines,
    required this.defaultTimeoutSeconds,
    required this.followRedirects,
    required this.verifySsl,
    required this.defaultUserAgent,
  });

  factory ThemeSettings.defaults() => const ThemeSettings(
        mode: NatorixThemeMode.system,
        useAmoled: false,
        useCustomSeed: false,
        seedColorValue: 0xFF17C3B2,
        mascotAnimations: true,
        editorFontSize: 14,
        wrapLines: true,
        defaultTimeoutSeconds: 30,
        followRedirects: true,
        verifySsl: true,
        defaultUserAgent: 'Natorix/1.0',
      );

  final NatorixThemeMode mode;
  final bool useAmoled;
  final bool useCustomSeed;
  final int seedColorValue;
  final bool mascotAnimations;
  final double editorFontSize;
  final bool wrapLines;
  final int defaultTimeoutSeconds;
  final bool followRedirects;
  final bool verifySsl;
  final String defaultUserAgent;

  Color get seedColor => Color(seedColorValue);

  ThemeSettings copyWith({
    NatorixThemeMode? mode,
    bool? useAmoled,
    bool? useCustomSeed,
    int? seedColorValue,
    bool? mascotAnimations,
    double? editorFontSize,
    bool? wrapLines,
    int? defaultTimeoutSeconds,
    bool? followRedirects,
    bool? verifySsl,
    String? defaultUserAgent,
  }) {
    return ThemeSettings(
      mode: mode ?? this.mode,
      useAmoled: useAmoled ?? this.useAmoled,
      useCustomSeed: useCustomSeed ?? this.useCustomSeed,
      seedColorValue: seedColorValue ?? this.seedColorValue,
      mascotAnimations: mascotAnimations ?? this.mascotAnimations,
      editorFontSize: editorFontSize ?? this.editorFontSize,
      wrapLines: wrapLines ?? this.wrapLines,
      defaultTimeoutSeconds: defaultTimeoutSeconds ?? this.defaultTimeoutSeconds,
      followRedirects: followRedirects ?? this.followRedirects,
      verifySsl: verifySsl ?? this.verifySsl,
      defaultUserAgent: defaultUserAgent ?? this.defaultUserAgent,
    );
  }

  Map<String, dynamic> toMap() => <String, dynamic>{
        'mode': mode.name,
        'useAmoled': useAmoled,
        'useCustomSeed': useCustomSeed,
        'seedColorValue': seedColorValue,
        'mascotAnimations': mascotAnimations,
        'editorFontSize': editorFontSize,
        'wrapLines': wrapLines,
        'defaultTimeoutSeconds': defaultTimeoutSeconds,
        'followRedirects': followRedirects,
        'verifySsl': verifySsl,
        'defaultUserAgent': defaultUserAgent,
      };

  static ThemeSettings fromMap(Map<String, dynamic> map) {
    return ThemeSettings(
      mode: NatorixThemeMode.values.firstWhere(
        (mode) => mode.name == map['mode'],
        orElse: () => NatorixThemeMode.system,
      ),
      useAmoled: map['useAmoled'] as bool? ?? false,
      useCustomSeed: map['useCustomSeed'] as bool? ?? false,
      seedColorValue: map['seedColorValue'] as int? ?? 0xFF17C3B2,
      mascotAnimations: map['mascotAnimations'] as bool? ?? true,
      editorFontSize: (map['editorFontSize'] as num?)?.toDouble() ?? 14,
      wrapLines: map['wrapLines'] as bool? ?? true,
      defaultTimeoutSeconds: map['defaultTimeoutSeconds'] as int? ?? 30,
      followRedirects: map['followRedirects'] as bool? ?? true,
      verifySsl: map['verifySsl'] as bool? ?? true,
      defaultUserAgent: map['defaultUserAgent'] as String? ?? 'Natorix/1.0',
    );
  }

  String toJson() => jsonEncode(toMap());

  static ThemeSettings fromJson(String source) =>
      fromMap(jsonDecode(source) as Map<String, dynamic>);
}
