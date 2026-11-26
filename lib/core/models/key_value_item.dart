import 'dart:convert';

import 'package:uuid/uuid.dart';

const _uuid = Uuid();

class KeyValueItem {
  KeyValueItem({
    String? id,
    this.key = '',
    this.value = '',
    this.enabled = true,
    this.description,
  }) : id = id ?? _uuid.v4();

  final String id;
  final String key;
  final String value;
  final bool enabled;
  final String? description;

  KeyValueItem copyWith({
    String? id,
    String? key,
    String? value,
    bool? enabled,
    String? description,
  }) {
    return KeyValueItem(
      id: id ?? this.id,
      key: key ?? this.key,
      value: value ?? this.value,
      enabled: enabled ?? this.enabled,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'key': key,
        'value': value,
        'enabled': enabled,
        'description': description,
      };

  static KeyValueItem fromMap(Map<String, dynamic> map) => KeyValueItem(
        id: map['id'] as String?,
        key: map['key'] as String? ?? '',
        value: map['value'] as String? ?? '',
        enabled: map['enabled'] as bool? ?? true,
        description: map['description'] as String?,
      );

  static String encodeList(List<KeyValueItem> value) =>
      jsonEncode(value.map((item) => item.toMap()).toList());

  static List<KeyValueItem> decodeList(String value) {
    if (value.isEmpty) return <KeyValueItem>[];
    final dynamic decoded = jsonDecode(value);
    if (decoded is! List) return <KeyValueItem>[];
    return decoded
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .map(KeyValueItem.fromMap)
        .toList(growable: false);
  }
}

class FormFieldItem {
  FormFieldItem({
    String? id,
    this.key = '',
    this.value = '',
    this.filePath,
    this.fieldType = FormFieldType.text,
    this.enabled = true,
  }) : id = id ?? _uuid.v4();

  final String id;
  final String key;
  final String value;
  final String? filePath;
  final FormFieldType fieldType;
  final bool enabled;

  FormFieldItem copyWith({
    String? key,
    String? value,
    String? filePath,
    FormFieldType? fieldType,
    bool? enabled,
  }) {
    return FormFieldItem(
      id: id,
      key: key ?? this.key,
      value: value ?? this.value,
      filePath: filePath ?? this.filePath,
      fieldType: fieldType ?? this.fieldType,
      enabled: enabled ?? this.enabled,
    );
  }

  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'key': key,
        'value': value,
        'filePath': filePath,
        'fieldType': fieldType.name,
        'enabled': enabled,
      };

  static FormFieldItem fromMap(Map<String, dynamic> map) => FormFieldItem(
        id: map['id'] as String?,
        key: map['key'] as String? ?? '',
        value: map['value'] as String? ?? '',
        filePath: map['filePath'] as String?,
        fieldType: FormFieldType.values.firstWhere(
          (type) => type.name == map['fieldType'],
          orElse: () => FormFieldType.text,
        ),
        enabled: map['enabled'] as bool? ?? true,
      );

  static String encodeList(List<FormFieldItem> value) =>
      jsonEncode(value.map((item) => item.toMap()).toList());

  static List<FormFieldItem> decodeList(String value) {
    if (value.isEmpty) return <FormFieldItem>[];
    final dynamic decoded = jsonDecode(value);
    if (decoded is! List) return <FormFieldItem>[];
    return decoded
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .map(FormFieldItem.fromMap)
        .toList(growable: false);
  }
}

enum FormFieldType { text, file }

class EnvVariable {
  EnvVariable({
    String? id,
    this.key = '',
    this.value = '',
    this.isSecret = false,
    this.enabled = true,
  }) : id = id ?? _uuid.v4();

  final String id;
  final String key;
  final String value;
  final bool isSecret;
  final bool enabled;

  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'key': key,
        'value': value,
        'isSecret': isSecret,
        'enabled': enabled,
      };

  static EnvVariable fromMap(Map<String, dynamic> map) => EnvVariable(
        id: map['id'] as String?,
        key: map['key'] as String? ?? '',
        value: map['value'] as String? ?? '',
        isSecret: map['isSecret'] as bool? ?? false,
        enabled: map['enabled'] as bool? ?? true,
      );

  static String encodeList(List<EnvVariable> value) =>
      jsonEncode(value.map((item) => item.toMap()).toList());

  static List<EnvVariable> decodeList(String value) {
    if (value.isEmpty) return <EnvVariable>[];
    final dynamic decoded = jsonDecode(value);
    if (decoded is! List) return <EnvVariable>[];
    return decoded
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .map(EnvVariable.fromMap)
        .toList(growable: false);
  }
}
