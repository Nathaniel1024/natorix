import '../models/key_value_item.dart';

class InterpolationEngine {
  static final _variableRegex = RegExp(r'\{\{\s*([\w.-]+)\s*\}\}');

  String resolve(String input, List<EnvVariable> variables) {
    final map = <String, String>{
      for (final variable in variables)
        if (variable.enabled && variable.key.isNotEmpty) variable.key: variable.value,
    };

    return input.replaceAllMapped(_variableRegex, (match) {
      final key = match.group(1) ?? '';
      return map[key] ?? match.group(0) ?? '';
    });
  }

  Map<String, String> resolveHeaders(List<KeyValueItem> headers, List<EnvVariable> vars) {
    return <String, String>{
      for (final header in headers)
        if (header.enabled && header.key.trim().isNotEmpty)
          resolve(header.key.trim(), vars): resolve(header.value, vars),
    };
  }

  Map<String, dynamic> resolveDynamicMap(Map<String, dynamic> raw, List<EnvVariable> vars) {
    return raw.map((key, value) {
      if (value is String) {
        return MapEntry(key, resolve(value, vars));
      }
      return MapEntry(key, value);
    });
  }
}
