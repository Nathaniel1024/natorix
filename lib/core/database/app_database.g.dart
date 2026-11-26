// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CollectionsTable extends Collections
    with TableInfo<$CollectionsTable, Collection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CollectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('folder'),
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<int> colorHex = GeneratedColumn<int>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF17C3B2),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    iconName,
    colorHex,
    sortOrder,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<Collection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Collection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Collection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_hex'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CollectionsTable createAlias(String alias) {
    return $CollectionsTable(attachedDatabase, alias);
  }
}

class Collection extends DataClass implements Insertable<Collection> {
  final int id;
  final String name;
  final String? description;
  final String iconName;
  final int colorHex;
  final int sortOrder;
  final DateTime createdAt;
  const Collection({
    required this.id,
    required this.name,
    this.description,
    required this.iconName,
    required this.colorHex,
    required this.sortOrder,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['icon_name'] = Variable<String>(iconName);
    map['color_hex'] = Variable<int>(colorHex);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CollectionsCompanion toCompanion(bool nullToAbsent) {
    return CollectionsCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      iconName: Value(iconName),
      colorHex: Value(colorHex),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory Collection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Collection(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      iconName: serializer.fromJson<String>(json['iconName']),
      colorHex: serializer.fromJson<int>(json['colorHex']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'iconName': serializer.toJson<String>(iconName),
      'colorHex': serializer.toJson<int>(colorHex),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Collection copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    String? iconName,
    int? colorHex,
    int? sortOrder,
    DateTime? createdAt,
  }) => Collection(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    iconName: iconName ?? this.iconName,
    colorHex: colorHex ?? this.colorHex,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
  );
  Collection copyWithCompanion(CollectionsCompanion data) {
    return Collection(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Collection(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('iconName: $iconName, ')
          ..write('colorHex: $colorHex, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    iconName,
    colorHex,
    sortOrder,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Collection &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.iconName == this.iconName &&
          other.colorHex == this.colorHex &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class CollectionsCompanion extends UpdateCompanion<Collection> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> iconName;
  final Value<int> colorHex;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  const CollectionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.iconName = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CollectionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.iconName = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Collection> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? iconName,
    Expression<int>? colorHex,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (iconName != null) 'icon_name': iconName,
      if (colorHex != null) 'color_hex': colorHex,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CollectionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String>? iconName,
    Value<int>? colorHex,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
  }) {
    return CollectionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      colorHex: colorHex ?? this.colorHex,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<int>(colorHex.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CollectionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('iconName: $iconName, ')
          ..write('colorHex: $colorHex, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ApiRequestsTable extends ApiRequests
    with TableInfo<$ApiRequestsTable, ApiRequest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApiRequestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  @override
  late final GeneratedColumn<int> collectionId = GeneratedColumn<int>(
    'collection_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES collections (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _protocolMeta = const VerificationMeta(
    'protocol',
  );
  @override
  late final GeneratedColumn<String> protocol = GeneratedColumn<String>(
    'protocol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('http'),
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('GET'),
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _headersJsonMeta = const VerificationMeta(
    'headersJson',
  );
  @override
  late final GeneratedColumn<String> headersJson = GeneratedColumn<String>(
    'headers_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _queryParamsJsonMeta = const VerificationMeta(
    'queryParamsJson',
  );
  @override
  late final GeneratedColumn<String> queryParamsJson = GeneratedColumn<String>(
    'query_params_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _bodyTypeMeta = const VerificationMeta(
    'bodyType',
  );
  @override
  late final GeneratedColumn<String> bodyType = GeneratedColumn<String>(
    'body_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _rawSubTypeMeta = const VerificationMeta(
    'rawSubType',
  );
  @override
  late final GeneratedColumn<String> rawSubType = GeneratedColumn<String>(
    'raw_sub_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('text'),
  );
  static const VerificationMeta _bodyContentMeta = const VerificationMeta(
    'bodyContent',
  );
  @override
  late final GeneratedColumn<String> bodyContent = GeneratedColumn<String>(
    'body_content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _graphqlVariablesJsonMeta =
      const VerificationMeta('graphqlVariablesJson');
  @override
  late final GeneratedColumn<String> graphqlVariablesJson =
      GeneratedColumn<String>(
        'graphql_variables_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _formFieldsJsonMeta = const VerificationMeta(
    'formFieldsJson',
  );
  @override
  late final GeneratedColumn<String> formFieldsJson = GeneratedColumn<String>(
    'form_fields_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _authTypeMeta = const VerificationMeta(
    'authType',
  );
  @override
  late final GeneratedColumn<String> authType = GeneratedColumn<String>(
    'auth_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _authConfigJsonMeta = const VerificationMeta(
    'authConfigJson',
  );
  @override
  late final GeneratedColumn<String> authConfigJson = GeneratedColumn<String>(
    'auth_config_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    collectionId,
    name,
    protocol,
    method,
    url,
    headersJson,
    queryParamsJson,
    bodyType,
    rawSubType,
    bodyContent,
    graphqlVariablesJson,
    formFieldsJson,
    authType,
    authConfigJson,
    sortOrder,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'api_requests';
  @override
  VerificationContext validateIntegrity(
    Insertable<ApiRequest> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('protocol')) {
      context.handle(
        _protocolMeta,
        protocol.isAcceptableOrUnknown(data['protocol']!, _protocolMeta),
      );
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('headers_json')) {
      context.handle(
        _headersJsonMeta,
        headersJson.isAcceptableOrUnknown(
          data['headers_json']!,
          _headersJsonMeta,
        ),
      );
    }
    if (data.containsKey('query_params_json')) {
      context.handle(
        _queryParamsJsonMeta,
        queryParamsJson.isAcceptableOrUnknown(
          data['query_params_json']!,
          _queryParamsJsonMeta,
        ),
      );
    }
    if (data.containsKey('body_type')) {
      context.handle(
        _bodyTypeMeta,
        bodyType.isAcceptableOrUnknown(data['body_type']!, _bodyTypeMeta),
      );
    }
    if (data.containsKey('raw_sub_type')) {
      context.handle(
        _rawSubTypeMeta,
        rawSubType.isAcceptableOrUnknown(
          data['raw_sub_type']!,
          _rawSubTypeMeta,
        ),
      );
    }
    if (data.containsKey('body_content')) {
      context.handle(
        _bodyContentMeta,
        bodyContent.isAcceptableOrUnknown(
          data['body_content']!,
          _bodyContentMeta,
        ),
      );
    }
    if (data.containsKey('graphql_variables_json')) {
      context.handle(
        _graphqlVariablesJsonMeta,
        graphqlVariablesJson.isAcceptableOrUnknown(
          data['graphql_variables_json']!,
          _graphqlVariablesJsonMeta,
        ),
      );
    }
    if (data.containsKey('form_fields_json')) {
      context.handle(
        _formFieldsJsonMeta,
        formFieldsJson.isAcceptableOrUnknown(
          data['form_fields_json']!,
          _formFieldsJsonMeta,
        ),
      );
    }
    if (data.containsKey('auth_type')) {
      context.handle(
        _authTypeMeta,
        authType.isAcceptableOrUnknown(data['auth_type']!, _authTypeMeta),
      );
    }
    if (data.containsKey('auth_config_json')) {
      context.handle(
        _authConfigJsonMeta,
        authConfigJson.isAcceptableOrUnknown(
          data['auth_config_json']!,
          _authConfigJsonMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ApiRequest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApiRequest(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}collection_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      protocol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}protocol'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      headersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}headers_json'],
      )!,
      queryParamsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query_params_json'],
      )!,
      bodyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_type'],
      )!,
      rawSubType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_sub_type'],
      )!,
      bodyContent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_content'],
      )!,
      graphqlVariablesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}graphql_variables_json'],
      ),
      formFieldsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}form_fields_json'],
      )!,
      authType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_type'],
      )!,
      authConfigJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_config_json'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ApiRequestsTable createAlias(String alias) {
    return $ApiRequestsTable(attachedDatabase, alias);
  }
}

class ApiRequest extends DataClass implements Insertable<ApiRequest> {
  final int id;
  final int? collectionId;
  final String name;
  final String protocol;
  final String method;
  final String url;
  final String headersJson;
  final String queryParamsJson;
  final String bodyType;
  final String rawSubType;
  final String bodyContent;
  final String? graphqlVariablesJson;
  final String formFieldsJson;
  final String authType;
  final String authConfigJson;
  final int sortOrder;
  final DateTime updatedAt;
  const ApiRequest({
    required this.id,
    this.collectionId,
    required this.name,
    required this.protocol,
    required this.method,
    required this.url,
    required this.headersJson,
    required this.queryParamsJson,
    required this.bodyType,
    required this.rawSubType,
    required this.bodyContent,
    this.graphqlVariablesJson,
    required this.formFieldsJson,
    required this.authType,
    required this.authConfigJson,
    required this.sortOrder,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || collectionId != null) {
      map['collection_id'] = Variable<int>(collectionId);
    }
    map['name'] = Variable<String>(name);
    map['protocol'] = Variable<String>(protocol);
    map['method'] = Variable<String>(method);
    map['url'] = Variable<String>(url);
    map['headers_json'] = Variable<String>(headersJson);
    map['query_params_json'] = Variable<String>(queryParamsJson);
    map['body_type'] = Variable<String>(bodyType);
    map['raw_sub_type'] = Variable<String>(rawSubType);
    map['body_content'] = Variable<String>(bodyContent);
    if (!nullToAbsent || graphqlVariablesJson != null) {
      map['graphql_variables_json'] = Variable<String>(graphqlVariablesJson);
    }
    map['form_fields_json'] = Variable<String>(formFieldsJson);
    map['auth_type'] = Variable<String>(authType);
    map['auth_config_json'] = Variable<String>(authConfigJson);
    map['sort_order'] = Variable<int>(sortOrder);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ApiRequestsCompanion toCompanion(bool nullToAbsent) {
    return ApiRequestsCompanion(
      id: Value(id),
      collectionId: collectionId == null && nullToAbsent
          ? const Value.absent()
          : Value(collectionId),
      name: Value(name),
      protocol: Value(protocol),
      method: Value(method),
      url: Value(url),
      headersJson: Value(headersJson),
      queryParamsJson: Value(queryParamsJson),
      bodyType: Value(bodyType),
      rawSubType: Value(rawSubType),
      bodyContent: Value(bodyContent),
      graphqlVariablesJson: graphqlVariablesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(graphqlVariablesJson),
      formFieldsJson: Value(formFieldsJson),
      authType: Value(authType),
      authConfigJson: Value(authConfigJson),
      sortOrder: Value(sortOrder),
      updatedAt: Value(updatedAt),
    );
  }

  factory ApiRequest.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApiRequest(
      id: serializer.fromJson<int>(json['id']),
      collectionId: serializer.fromJson<int?>(json['collectionId']),
      name: serializer.fromJson<String>(json['name']),
      protocol: serializer.fromJson<String>(json['protocol']),
      method: serializer.fromJson<String>(json['method']),
      url: serializer.fromJson<String>(json['url']),
      headersJson: serializer.fromJson<String>(json['headersJson']),
      queryParamsJson: serializer.fromJson<String>(json['queryParamsJson']),
      bodyType: serializer.fromJson<String>(json['bodyType']),
      rawSubType: serializer.fromJson<String>(json['rawSubType']),
      bodyContent: serializer.fromJson<String>(json['bodyContent']),
      graphqlVariablesJson: serializer.fromJson<String?>(
        json['graphqlVariablesJson'],
      ),
      formFieldsJson: serializer.fromJson<String>(json['formFieldsJson']),
      authType: serializer.fromJson<String>(json['authType']),
      authConfigJson: serializer.fromJson<String>(json['authConfigJson']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'collectionId': serializer.toJson<int?>(collectionId),
      'name': serializer.toJson<String>(name),
      'protocol': serializer.toJson<String>(protocol),
      'method': serializer.toJson<String>(method),
      'url': serializer.toJson<String>(url),
      'headersJson': serializer.toJson<String>(headersJson),
      'queryParamsJson': serializer.toJson<String>(queryParamsJson),
      'bodyType': serializer.toJson<String>(bodyType),
      'rawSubType': serializer.toJson<String>(rawSubType),
      'bodyContent': serializer.toJson<String>(bodyContent),
      'graphqlVariablesJson': serializer.toJson<String?>(graphqlVariablesJson),
      'formFieldsJson': serializer.toJson<String>(formFieldsJson),
      'authType': serializer.toJson<String>(authType),
      'authConfigJson': serializer.toJson<String>(authConfigJson),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ApiRequest copyWith({
    int? id,
    Value<int?> collectionId = const Value.absent(),
    String? name,
    String? protocol,
    String? method,
    String? url,
    String? headersJson,
    String? queryParamsJson,
    String? bodyType,
    String? rawSubType,
    String? bodyContent,
    Value<String?> graphqlVariablesJson = const Value.absent(),
    String? formFieldsJson,
    String? authType,
    String? authConfigJson,
    int? sortOrder,
    DateTime? updatedAt,
  }) => ApiRequest(
    id: id ?? this.id,
    collectionId: collectionId.present ? collectionId.value : this.collectionId,
    name: name ?? this.name,
    protocol: protocol ?? this.protocol,
    method: method ?? this.method,
    url: url ?? this.url,
    headersJson: headersJson ?? this.headersJson,
    queryParamsJson: queryParamsJson ?? this.queryParamsJson,
    bodyType: bodyType ?? this.bodyType,
    rawSubType: rawSubType ?? this.rawSubType,
    bodyContent: bodyContent ?? this.bodyContent,
    graphqlVariablesJson: graphqlVariablesJson.present
        ? graphqlVariablesJson.value
        : this.graphqlVariablesJson,
    formFieldsJson: formFieldsJson ?? this.formFieldsJson,
    authType: authType ?? this.authType,
    authConfigJson: authConfigJson ?? this.authConfigJson,
    sortOrder: sortOrder ?? this.sortOrder,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ApiRequest copyWithCompanion(ApiRequestsCompanion data) {
    return ApiRequest(
      id: data.id.present ? data.id.value : this.id,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      name: data.name.present ? data.name.value : this.name,
      protocol: data.protocol.present ? data.protocol.value : this.protocol,
      method: data.method.present ? data.method.value : this.method,
      url: data.url.present ? data.url.value : this.url,
      headersJson: data.headersJson.present
          ? data.headersJson.value
          : this.headersJson,
      queryParamsJson: data.queryParamsJson.present
          ? data.queryParamsJson.value
          : this.queryParamsJson,
      bodyType: data.bodyType.present ? data.bodyType.value : this.bodyType,
      rawSubType: data.rawSubType.present
          ? data.rawSubType.value
          : this.rawSubType,
      bodyContent: data.bodyContent.present
          ? data.bodyContent.value
          : this.bodyContent,
      graphqlVariablesJson: data.graphqlVariablesJson.present
          ? data.graphqlVariablesJson.value
          : this.graphqlVariablesJson,
      formFieldsJson: data.formFieldsJson.present
          ? data.formFieldsJson.value
          : this.formFieldsJson,
      authType: data.authType.present ? data.authType.value : this.authType,
      authConfigJson: data.authConfigJson.present
          ? data.authConfigJson.value
          : this.authConfigJson,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApiRequest(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('name: $name, ')
          ..write('protocol: $protocol, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('headersJson: $headersJson, ')
          ..write('queryParamsJson: $queryParamsJson, ')
          ..write('bodyType: $bodyType, ')
          ..write('rawSubType: $rawSubType, ')
          ..write('bodyContent: $bodyContent, ')
          ..write('graphqlVariablesJson: $graphqlVariablesJson, ')
          ..write('formFieldsJson: $formFieldsJson, ')
          ..write('authType: $authType, ')
          ..write('authConfigJson: $authConfigJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    collectionId,
    name,
    protocol,
    method,
    url,
    headersJson,
    queryParamsJson,
    bodyType,
    rawSubType,
    bodyContent,
    graphqlVariablesJson,
    formFieldsJson,
    authType,
    authConfigJson,
    sortOrder,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApiRequest &&
          other.id == this.id &&
          other.collectionId == this.collectionId &&
          other.name == this.name &&
          other.protocol == this.protocol &&
          other.method == this.method &&
          other.url == this.url &&
          other.headersJson == this.headersJson &&
          other.queryParamsJson == this.queryParamsJson &&
          other.bodyType == this.bodyType &&
          other.rawSubType == this.rawSubType &&
          other.bodyContent == this.bodyContent &&
          other.graphqlVariablesJson == this.graphqlVariablesJson &&
          other.formFieldsJson == this.formFieldsJson &&
          other.authType == this.authType &&
          other.authConfigJson == this.authConfigJson &&
          other.sortOrder == this.sortOrder &&
          other.updatedAt == this.updatedAt);
}

class ApiRequestsCompanion extends UpdateCompanion<ApiRequest> {
  final Value<int> id;
  final Value<int?> collectionId;
  final Value<String> name;
  final Value<String> protocol;
  final Value<String> method;
  final Value<String> url;
  final Value<String> headersJson;
  final Value<String> queryParamsJson;
  final Value<String> bodyType;
  final Value<String> rawSubType;
  final Value<String> bodyContent;
  final Value<String?> graphqlVariablesJson;
  final Value<String> formFieldsJson;
  final Value<String> authType;
  final Value<String> authConfigJson;
  final Value<int> sortOrder;
  final Value<DateTime> updatedAt;
  const ApiRequestsCompanion({
    this.id = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.name = const Value.absent(),
    this.protocol = const Value.absent(),
    this.method = const Value.absent(),
    this.url = const Value.absent(),
    this.headersJson = const Value.absent(),
    this.queryParamsJson = const Value.absent(),
    this.bodyType = const Value.absent(),
    this.rawSubType = const Value.absent(),
    this.bodyContent = const Value.absent(),
    this.graphqlVariablesJson = const Value.absent(),
    this.formFieldsJson = const Value.absent(),
    this.authType = const Value.absent(),
    this.authConfigJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ApiRequestsCompanion.insert({
    this.id = const Value.absent(),
    this.collectionId = const Value.absent(),
    required String name,
    this.protocol = const Value.absent(),
    this.method = const Value.absent(),
    required String url,
    this.headersJson = const Value.absent(),
    this.queryParamsJson = const Value.absent(),
    this.bodyType = const Value.absent(),
    this.rawSubType = const Value.absent(),
    this.bodyContent = const Value.absent(),
    this.graphqlVariablesJson = const Value.absent(),
    this.formFieldsJson = const Value.absent(),
    this.authType = const Value.absent(),
    this.authConfigJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       url = Value(url);
  static Insertable<ApiRequest> custom({
    Expression<int>? id,
    Expression<int>? collectionId,
    Expression<String>? name,
    Expression<String>? protocol,
    Expression<String>? method,
    Expression<String>? url,
    Expression<String>? headersJson,
    Expression<String>? queryParamsJson,
    Expression<String>? bodyType,
    Expression<String>? rawSubType,
    Expression<String>? bodyContent,
    Expression<String>? graphqlVariablesJson,
    Expression<String>? formFieldsJson,
    Expression<String>? authType,
    Expression<String>? authConfigJson,
    Expression<int>? sortOrder,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (collectionId != null) 'collection_id': collectionId,
      if (name != null) 'name': name,
      if (protocol != null) 'protocol': protocol,
      if (method != null) 'method': method,
      if (url != null) 'url': url,
      if (headersJson != null) 'headers_json': headersJson,
      if (queryParamsJson != null) 'query_params_json': queryParamsJson,
      if (bodyType != null) 'body_type': bodyType,
      if (rawSubType != null) 'raw_sub_type': rawSubType,
      if (bodyContent != null) 'body_content': bodyContent,
      if (graphqlVariablesJson != null)
        'graphql_variables_json': graphqlVariablesJson,
      if (formFieldsJson != null) 'form_fields_json': formFieldsJson,
      if (authType != null) 'auth_type': authType,
      if (authConfigJson != null) 'auth_config_json': authConfigJson,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ApiRequestsCompanion copyWith({
    Value<int>? id,
    Value<int?>? collectionId,
    Value<String>? name,
    Value<String>? protocol,
    Value<String>? method,
    Value<String>? url,
    Value<String>? headersJson,
    Value<String>? queryParamsJson,
    Value<String>? bodyType,
    Value<String>? rawSubType,
    Value<String>? bodyContent,
    Value<String?>? graphqlVariablesJson,
    Value<String>? formFieldsJson,
    Value<String>? authType,
    Value<String>? authConfigJson,
    Value<int>? sortOrder,
    Value<DateTime>? updatedAt,
  }) {
    return ApiRequestsCompanion(
      id: id ?? this.id,
      collectionId: collectionId ?? this.collectionId,
      name: name ?? this.name,
      protocol: protocol ?? this.protocol,
      method: method ?? this.method,
      url: url ?? this.url,
      headersJson: headersJson ?? this.headersJson,
      queryParamsJson: queryParamsJson ?? this.queryParamsJson,
      bodyType: bodyType ?? this.bodyType,
      rawSubType: rawSubType ?? this.rawSubType,
      bodyContent: bodyContent ?? this.bodyContent,
      graphqlVariablesJson: graphqlVariablesJson ?? this.graphqlVariablesJson,
      formFieldsJson: formFieldsJson ?? this.formFieldsJson,
      authType: authType ?? this.authType,
      authConfigJson: authConfigJson ?? this.authConfigJson,
      sortOrder: sortOrder ?? this.sortOrder,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<int>(collectionId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (protocol.present) {
      map['protocol'] = Variable<String>(protocol.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (headersJson.present) {
      map['headers_json'] = Variable<String>(headersJson.value);
    }
    if (queryParamsJson.present) {
      map['query_params_json'] = Variable<String>(queryParamsJson.value);
    }
    if (bodyType.present) {
      map['body_type'] = Variable<String>(bodyType.value);
    }
    if (rawSubType.present) {
      map['raw_sub_type'] = Variable<String>(rawSubType.value);
    }
    if (bodyContent.present) {
      map['body_content'] = Variable<String>(bodyContent.value);
    }
    if (graphqlVariablesJson.present) {
      map['graphql_variables_json'] = Variable<String>(
        graphqlVariablesJson.value,
      );
    }
    if (formFieldsJson.present) {
      map['form_fields_json'] = Variable<String>(formFieldsJson.value);
    }
    if (authType.present) {
      map['auth_type'] = Variable<String>(authType.value);
    }
    if (authConfigJson.present) {
      map['auth_config_json'] = Variable<String>(authConfigJson.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApiRequestsCompanion(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('name: $name, ')
          ..write('protocol: $protocol, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('headersJson: $headersJson, ')
          ..write('queryParamsJson: $queryParamsJson, ')
          ..write('bodyType: $bodyType, ')
          ..write('rawSubType: $rawSubType, ')
          ..write('bodyContent: $bodyContent, ')
          ..write('graphqlVariablesJson: $graphqlVariablesJson, ')
          ..write('formFieldsJson: $formFieldsJson, ')
          ..write('authType: $authType, ')
          ..write('authConfigJson: $authConfigJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $EnvironmentsTable extends Environments
    with TableInfo<$EnvironmentsTable, Environment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnvironmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _variablesJsonMeta = const VerificationMeta(
    'variablesJson',
  );
  @override
  late final GeneratedColumn<String> variablesJson = GeneratedColumn<String>(
    'variables_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, variablesJson, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'environments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Environment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('variables_json')) {
      context.handle(
        _variablesJsonMeta,
        variablesJson.isAcceptableOrUnknown(
          data['variables_json']!,
          _variablesJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Environment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Environment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      variablesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variables_json'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $EnvironmentsTable createAlias(String alias) {
    return $EnvironmentsTable(attachedDatabase, alias);
  }
}

class Environment extends DataClass implements Insertable<Environment> {
  final int id;
  final String name;
  final String variablesJson;
  final bool isActive;
  const Environment({
    required this.id,
    required this.name,
    required this.variablesJson,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['variables_json'] = Variable<String>(variablesJson);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  EnvironmentsCompanion toCompanion(bool nullToAbsent) {
    return EnvironmentsCompanion(
      id: Value(id),
      name: Value(name),
      variablesJson: Value(variablesJson),
      isActive: Value(isActive),
    );
  }

  factory Environment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Environment(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      variablesJson: serializer.fromJson<String>(json['variablesJson']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'variablesJson': serializer.toJson<String>(variablesJson),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Environment copyWith({
    int? id,
    String? name,
    String? variablesJson,
    bool? isActive,
  }) => Environment(
    id: id ?? this.id,
    name: name ?? this.name,
    variablesJson: variablesJson ?? this.variablesJson,
    isActive: isActive ?? this.isActive,
  );
  Environment copyWithCompanion(EnvironmentsCompanion data) {
    return Environment(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      variablesJson: data.variablesJson.present
          ? data.variablesJson.value
          : this.variablesJson,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Environment(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('variablesJson: $variablesJson, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, variablesJson, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Environment &&
          other.id == this.id &&
          other.name == this.name &&
          other.variablesJson == this.variablesJson &&
          other.isActive == this.isActive);
}

class EnvironmentsCompanion extends UpdateCompanion<Environment> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> variablesJson;
  final Value<bool> isActive;
  const EnvironmentsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.variablesJson = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  EnvironmentsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.variablesJson = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Environment> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? variablesJson,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (variablesJson != null) 'variables_json': variablesJson,
      if (isActive != null) 'is_active': isActive,
    });
  }

  EnvironmentsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? variablesJson,
    Value<bool>? isActive,
  }) {
    return EnvironmentsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      variablesJson: variablesJson ?? this.variablesJson,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (variablesJson.present) {
      map['variables_json'] = Variable<String>(variablesJson.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('variablesJson: $variablesJson, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $CustomPresetsTable extends CustomPresets
    with TableInfo<$CustomPresetsTable, CustomPreset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomPresetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyTextMeta = const VerificationMeta(
    'keyText',
  );
  @override
  late final GeneratedColumn<String> keyText = GeneratedColumn<String>(
    'key_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueTextMeta = const VerificationMeta(
    'valueText',
  );
  @override
  late final GeneratedColumn<String> valueText = GeneratedColumn<String>(
    'value_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    category,
    label,
    keyText,
    valueText,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_presets';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomPreset> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('key_text')) {
      context.handle(
        _keyTextMeta,
        keyText.isAcceptableOrUnknown(data['key_text']!, _keyTextMeta),
      );
    } else if (isInserting) {
      context.missing(_keyTextMeta);
    }
    if (data.containsKey('value_text')) {
      context.handle(
        _valueTextMeta,
        valueText.isAcceptableOrUnknown(data['value_text']!, _valueTextMeta),
      );
    } else if (isInserting) {
      context.missing(_valueTextMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomPreset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomPreset(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      keyText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_text'],
      )!,
      valueText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_text'],
      )!,
    );
  }

  @override
  $CustomPresetsTable createAlias(String alias) {
    return $CustomPresetsTable(attachedDatabase, alias);
  }
}

class CustomPreset extends DataClass implements Insertable<CustomPreset> {
  final int id;
  final String category;
  final String label;
  final String keyText;
  final String valueText;
  const CustomPreset({
    required this.id,
    required this.category,
    required this.label,
    required this.keyText,
    required this.valueText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category'] = Variable<String>(category);
    map['label'] = Variable<String>(label);
    map['key_text'] = Variable<String>(keyText);
    map['value_text'] = Variable<String>(valueText);
    return map;
  }

  CustomPresetsCompanion toCompanion(bool nullToAbsent) {
    return CustomPresetsCompanion(
      id: Value(id),
      category: Value(category),
      label: Value(label),
      keyText: Value(keyText),
      valueText: Value(valueText),
    );
  }

  factory CustomPreset.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomPreset(
      id: serializer.fromJson<int>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      label: serializer.fromJson<String>(json['label']),
      keyText: serializer.fromJson<String>(json['keyText']),
      valueText: serializer.fromJson<String>(json['valueText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'category': serializer.toJson<String>(category),
      'label': serializer.toJson<String>(label),
      'keyText': serializer.toJson<String>(keyText),
      'valueText': serializer.toJson<String>(valueText),
    };
  }

  CustomPreset copyWith({
    int? id,
    String? category,
    String? label,
    String? keyText,
    String? valueText,
  }) => CustomPreset(
    id: id ?? this.id,
    category: category ?? this.category,
    label: label ?? this.label,
    keyText: keyText ?? this.keyText,
    valueText: valueText ?? this.valueText,
  );
  CustomPreset copyWithCompanion(CustomPresetsCompanion data) {
    return CustomPreset(
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      label: data.label.present ? data.label.value : this.label,
      keyText: data.keyText.present ? data.keyText.value : this.keyText,
      valueText: data.valueText.present ? data.valueText.value : this.valueText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomPreset(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('label: $label, ')
          ..write('keyText: $keyText, ')
          ..write('valueText: $valueText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, category, label, keyText, valueText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomPreset &&
          other.id == this.id &&
          other.category == this.category &&
          other.label == this.label &&
          other.keyText == this.keyText &&
          other.valueText == this.valueText);
}

class CustomPresetsCompanion extends UpdateCompanion<CustomPreset> {
  final Value<int> id;
  final Value<String> category;
  final Value<String> label;
  final Value<String> keyText;
  final Value<String> valueText;
  const CustomPresetsCompanion({
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.label = const Value.absent(),
    this.keyText = const Value.absent(),
    this.valueText = const Value.absent(),
  });
  CustomPresetsCompanion.insert({
    this.id = const Value.absent(),
    required String category,
    required String label,
    required String keyText,
    required String valueText,
  }) : category = Value(category),
       label = Value(label),
       keyText = Value(keyText),
       valueText = Value(valueText);
  static Insertable<CustomPreset> custom({
    Expression<int>? id,
    Expression<String>? category,
    Expression<String>? label,
    Expression<String>? keyText,
    Expression<String>? valueText,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (label != null) 'label': label,
      if (keyText != null) 'key_text': keyText,
      if (valueText != null) 'value_text': valueText,
    });
  }

  CustomPresetsCompanion copyWith({
    Value<int>? id,
    Value<String>? category,
    Value<String>? label,
    Value<String>? keyText,
    Value<String>? valueText,
  }) {
    return CustomPresetsCompanion(
      id: id ?? this.id,
      category: category ?? this.category,
      label: label ?? this.label,
      keyText: keyText ?? this.keyText,
      valueText: valueText ?? this.valueText,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (keyText.present) {
      map['key_text'] = Variable<String>(keyText.value);
    }
    if (valueText.present) {
      map['value_text'] = Variable<String>(valueText.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomPresetsCompanion(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('label: $label, ')
          ..write('keyText: $keyText, ')
          ..write('valueText: $valueText')
          ..write(')'))
        .toString();
  }
}

class $RequestHistoryTable extends RequestHistory
    with TableInfo<$RequestHistoryTable, RequestHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _protocolMeta = const VerificationMeta(
    'protocol',
  );
  @override
  late final GeneratedColumn<String> protocol = GeneratedColumn<String>(
    'protocol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyTypeMeta = const VerificationMeta(
    'bodyType',
  );
  @override
  late final GeneratedColumn<String> bodyType = GeneratedColumn<String>(
    'body_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _requestBodyMeta = const VerificationMeta(
    'requestBody',
  );
  @override
  late final GeneratedColumn<String> requestBody = GeneratedColumn<String>(
    'request_body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _statusCodeMeta = const VerificationMeta(
    'statusCode',
  );
  @override
  late final GeneratedColumn<int> statusCode = GeneratedColumn<int>(
    'status_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latencyMsMeta = const VerificationMeta(
    'latencyMs',
  );
  @override
  late final GeneratedColumn<int> latencyMs = GeneratedColumn<int>(
    'latency_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseSizeBytesMeta = const VerificationMeta(
    'responseSizeBytes',
  );
  @override
  late final GeneratedColumn<int> responseSizeBytes = GeneratedColumn<int>(
    'response_size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestHeadersJsonMeta =
      const VerificationMeta('requestHeadersJson');
  @override
  late final GeneratedColumn<String> requestHeadersJson =
      GeneratedColumn<String>(
        'request_headers_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _responseHeadersJsonMeta =
      const VerificationMeta('responseHeadersJson');
  @override
  late final GeneratedColumn<String> responseHeadersJson =
      GeneratedColumn<String>(
        'response_headers_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _responseBodyMeta = const VerificationMeta(
    'responseBody',
  );
  @override
  late final GeneratedColumn<String> responseBody = GeneratedColumn<String>(
    'response_body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _executedAtMeta = const VerificationMeta(
    'executedAt',
  );
  @override
  late final GeneratedColumn<DateTime> executedAt = GeneratedColumn<DateTime>(
    'executed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    protocol,
    method,
    url,
    bodyType,
    requestBody,
    statusCode,
    latencyMs,
    responseSizeBytes,
    requestHeadersJson,
    responseHeadersJson,
    responseBody,
    executedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'request_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<RequestHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('protocol')) {
      context.handle(
        _protocolMeta,
        protocol.isAcceptableOrUnknown(data['protocol']!, _protocolMeta),
      );
    } else if (isInserting) {
      context.missing(_protocolMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('body_type')) {
      context.handle(
        _bodyTypeMeta,
        bodyType.isAcceptableOrUnknown(data['body_type']!, _bodyTypeMeta),
      );
    }
    if (data.containsKey('request_body')) {
      context.handle(
        _requestBodyMeta,
        requestBody.isAcceptableOrUnknown(
          data['request_body']!,
          _requestBodyMeta,
        ),
      );
    }
    if (data.containsKey('status_code')) {
      context.handle(
        _statusCodeMeta,
        statusCode.isAcceptableOrUnknown(data['status_code']!, _statusCodeMeta),
      );
    }
    if (data.containsKey('latency_ms')) {
      context.handle(
        _latencyMsMeta,
        latencyMs.isAcceptableOrUnknown(data['latency_ms']!, _latencyMsMeta),
      );
    } else if (isInserting) {
      context.missing(_latencyMsMeta);
    }
    if (data.containsKey('response_size_bytes')) {
      context.handle(
        _responseSizeBytesMeta,
        responseSizeBytes.isAcceptableOrUnknown(
          data['response_size_bytes']!,
          _responseSizeBytesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_responseSizeBytesMeta);
    }
    if (data.containsKey('request_headers_json')) {
      context.handle(
        _requestHeadersJsonMeta,
        requestHeadersJson.isAcceptableOrUnknown(
          data['request_headers_json']!,
          _requestHeadersJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestHeadersJsonMeta);
    }
    if (data.containsKey('response_headers_json')) {
      context.handle(
        _responseHeadersJsonMeta,
        responseHeadersJson.isAcceptableOrUnknown(
          data['response_headers_json']!,
          _responseHeadersJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_responseHeadersJsonMeta);
    }
    if (data.containsKey('response_body')) {
      context.handle(
        _responseBodyMeta,
        responseBody.isAcceptableOrUnknown(
          data['response_body']!,
          _responseBodyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_responseBodyMeta);
    }
    if (data.containsKey('executed_at')) {
      context.handle(
        _executedAtMeta,
        executedAt.isAcceptableOrUnknown(data['executed_at']!, _executedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      protocol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}protocol'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      bodyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_type'],
      )!,
      requestBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_body'],
      )!,
      statusCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status_code'],
      ),
      latencyMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}latency_ms'],
      )!,
      responseSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_size_bytes'],
      )!,
      requestHeadersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_headers_json'],
      )!,
      responseHeadersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_headers_json'],
      )!,
      responseBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_body'],
      )!,
      executedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}executed_at'],
      )!,
    );
  }

  @override
  $RequestHistoryTable createAlias(String alias) {
    return $RequestHistoryTable(attachedDatabase, alias);
  }
}

class RequestHistoryData extends DataClass
    implements Insertable<RequestHistoryData> {
  final int id;
  final String protocol;
  final String method;
  final String url;
  final String bodyType;
  final String requestBody;
  final int? statusCode;
  final int latencyMs;
  final int responseSizeBytes;
  final String requestHeadersJson;
  final String responseHeadersJson;
  final String responseBody;
  final DateTime executedAt;
  const RequestHistoryData({
    required this.id,
    required this.protocol,
    required this.method,
    required this.url,
    required this.bodyType,
    required this.requestBody,
    this.statusCode,
    required this.latencyMs,
    required this.responseSizeBytes,
    required this.requestHeadersJson,
    required this.responseHeadersJson,
    required this.responseBody,
    required this.executedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['protocol'] = Variable<String>(protocol);
    map['method'] = Variable<String>(method);
    map['url'] = Variable<String>(url);
    map['body_type'] = Variable<String>(bodyType);
    map['request_body'] = Variable<String>(requestBody);
    if (!nullToAbsent || statusCode != null) {
      map['status_code'] = Variable<int>(statusCode);
    }
    map['latency_ms'] = Variable<int>(latencyMs);
    map['response_size_bytes'] = Variable<int>(responseSizeBytes);
    map['request_headers_json'] = Variable<String>(requestHeadersJson);
    map['response_headers_json'] = Variable<String>(responseHeadersJson);
    map['response_body'] = Variable<String>(responseBody);
    map['executed_at'] = Variable<DateTime>(executedAt);
    return map;
  }

  RequestHistoryCompanion toCompanion(bool nullToAbsent) {
    return RequestHistoryCompanion(
      id: Value(id),
      protocol: Value(protocol),
      method: Value(method),
      url: Value(url),
      bodyType: Value(bodyType),
      requestBody: Value(requestBody),
      statusCode: statusCode == null && nullToAbsent
          ? const Value.absent()
          : Value(statusCode),
      latencyMs: Value(latencyMs),
      responseSizeBytes: Value(responseSizeBytes),
      requestHeadersJson: Value(requestHeadersJson),
      responseHeadersJson: Value(responseHeadersJson),
      responseBody: Value(responseBody),
      executedAt: Value(executedAt),
    );
  }

  factory RequestHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestHistoryData(
      id: serializer.fromJson<int>(json['id']),
      protocol: serializer.fromJson<String>(json['protocol']),
      method: serializer.fromJson<String>(json['method']),
      url: serializer.fromJson<String>(json['url']),
      bodyType: serializer.fromJson<String>(json['bodyType']),
      requestBody: serializer.fromJson<String>(json['requestBody']),
      statusCode: serializer.fromJson<int?>(json['statusCode']),
      latencyMs: serializer.fromJson<int>(json['latencyMs']),
      responseSizeBytes: serializer.fromJson<int>(json['responseSizeBytes']),
      requestHeadersJson: serializer.fromJson<String>(
        json['requestHeadersJson'],
      ),
      responseHeadersJson: serializer.fromJson<String>(
        json['responseHeadersJson'],
      ),
      responseBody: serializer.fromJson<String>(json['responseBody']),
      executedAt: serializer.fromJson<DateTime>(json['executedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'protocol': serializer.toJson<String>(protocol),
      'method': serializer.toJson<String>(method),
      'url': serializer.toJson<String>(url),
      'bodyType': serializer.toJson<String>(bodyType),
      'requestBody': serializer.toJson<String>(requestBody),
      'statusCode': serializer.toJson<int?>(statusCode),
      'latencyMs': serializer.toJson<int>(latencyMs),
      'responseSizeBytes': serializer.toJson<int>(responseSizeBytes),
      'requestHeadersJson': serializer.toJson<String>(requestHeadersJson),
      'responseHeadersJson': serializer.toJson<String>(responseHeadersJson),
      'responseBody': serializer.toJson<String>(responseBody),
      'executedAt': serializer.toJson<DateTime>(executedAt),
    };
  }

  RequestHistoryData copyWith({
    int? id,
    String? protocol,
    String? method,
    String? url,
    String? bodyType,
    String? requestBody,
    Value<int?> statusCode = const Value.absent(),
    int? latencyMs,
    int? responseSizeBytes,
    String? requestHeadersJson,
    String? responseHeadersJson,
    String? responseBody,
    DateTime? executedAt,
  }) => RequestHistoryData(
    id: id ?? this.id,
    protocol: protocol ?? this.protocol,
    method: method ?? this.method,
    url: url ?? this.url,
    bodyType: bodyType ?? this.bodyType,
    requestBody: requestBody ?? this.requestBody,
    statusCode: statusCode.present ? statusCode.value : this.statusCode,
    latencyMs: latencyMs ?? this.latencyMs,
    responseSizeBytes: responseSizeBytes ?? this.responseSizeBytes,
    requestHeadersJson: requestHeadersJson ?? this.requestHeadersJson,
    responseHeadersJson: responseHeadersJson ?? this.responseHeadersJson,
    responseBody: responseBody ?? this.responseBody,
    executedAt: executedAt ?? this.executedAt,
  );
  RequestHistoryData copyWithCompanion(RequestHistoryCompanion data) {
    return RequestHistoryData(
      id: data.id.present ? data.id.value : this.id,
      protocol: data.protocol.present ? data.protocol.value : this.protocol,
      method: data.method.present ? data.method.value : this.method,
      url: data.url.present ? data.url.value : this.url,
      bodyType: data.bodyType.present ? data.bodyType.value : this.bodyType,
      requestBody: data.requestBody.present
          ? data.requestBody.value
          : this.requestBody,
      statusCode: data.statusCode.present
          ? data.statusCode.value
          : this.statusCode,
      latencyMs: data.latencyMs.present ? data.latencyMs.value : this.latencyMs,
      responseSizeBytes: data.responseSizeBytes.present
          ? data.responseSizeBytes.value
          : this.responseSizeBytes,
      requestHeadersJson: data.requestHeadersJson.present
          ? data.requestHeadersJson.value
          : this.requestHeadersJson,
      responseHeadersJson: data.responseHeadersJson.present
          ? data.responseHeadersJson.value
          : this.responseHeadersJson,
      responseBody: data.responseBody.present
          ? data.responseBody.value
          : this.responseBody,
      executedAt: data.executedAt.present
          ? data.executedAt.value
          : this.executedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestHistoryData(')
          ..write('id: $id, ')
          ..write('protocol: $protocol, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('bodyType: $bodyType, ')
          ..write('requestBody: $requestBody, ')
          ..write('statusCode: $statusCode, ')
          ..write('latencyMs: $latencyMs, ')
          ..write('responseSizeBytes: $responseSizeBytes, ')
          ..write('requestHeadersJson: $requestHeadersJson, ')
          ..write('responseHeadersJson: $responseHeadersJson, ')
          ..write('responseBody: $responseBody, ')
          ..write('executedAt: $executedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    protocol,
    method,
    url,
    bodyType,
    requestBody,
    statusCode,
    latencyMs,
    responseSizeBytes,
    requestHeadersJson,
    responseHeadersJson,
    responseBody,
    executedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestHistoryData &&
          other.id == this.id &&
          other.protocol == this.protocol &&
          other.method == this.method &&
          other.url == this.url &&
          other.bodyType == this.bodyType &&
          other.requestBody == this.requestBody &&
          other.statusCode == this.statusCode &&
          other.latencyMs == this.latencyMs &&
          other.responseSizeBytes == this.responseSizeBytes &&
          other.requestHeadersJson == this.requestHeadersJson &&
          other.responseHeadersJson == this.responseHeadersJson &&
          other.responseBody == this.responseBody &&
          other.executedAt == this.executedAt);
}

class RequestHistoryCompanion extends UpdateCompanion<RequestHistoryData> {
  final Value<int> id;
  final Value<String> protocol;
  final Value<String> method;
  final Value<String> url;
  final Value<String> bodyType;
  final Value<String> requestBody;
  final Value<int?> statusCode;
  final Value<int> latencyMs;
  final Value<int> responseSizeBytes;
  final Value<String> requestHeadersJson;
  final Value<String> responseHeadersJson;
  final Value<String> responseBody;
  final Value<DateTime> executedAt;
  const RequestHistoryCompanion({
    this.id = const Value.absent(),
    this.protocol = const Value.absent(),
    this.method = const Value.absent(),
    this.url = const Value.absent(),
    this.bodyType = const Value.absent(),
    this.requestBody = const Value.absent(),
    this.statusCode = const Value.absent(),
    this.latencyMs = const Value.absent(),
    this.responseSizeBytes = const Value.absent(),
    this.requestHeadersJson = const Value.absent(),
    this.responseHeadersJson = const Value.absent(),
    this.responseBody = const Value.absent(),
    this.executedAt = const Value.absent(),
  });
  RequestHistoryCompanion.insert({
    this.id = const Value.absent(),
    required String protocol,
    required String method,
    required String url,
    this.bodyType = const Value.absent(),
    this.requestBody = const Value.absent(),
    this.statusCode = const Value.absent(),
    required int latencyMs,
    required int responseSizeBytes,
    required String requestHeadersJson,
    required String responseHeadersJson,
    required String responseBody,
    this.executedAt = const Value.absent(),
  }) : protocol = Value(protocol),
       method = Value(method),
       url = Value(url),
       latencyMs = Value(latencyMs),
       responseSizeBytes = Value(responseSizeBytes),
       requestHeadersJson = Value(requestHeadersJson),
       responseHeadersJson = Value(responseHeadersJson),
       responseBody = Value(responseBody);
  static Insertable<RequestHistoryData> custom({
    Expression<int>? id,
    Expression<String>? protocol,
    Expression<String>? method,
    Expression<String>? url,
    Expression<String>? bodyType,
    Expression<String>? requestBody,
    Expression<int>? statusCode,
    Expression<int>? latencyMs,
    Expression<int>? responseSizeBytes,
    Expression<String>? requestHeadersJson,
    Expression<String>? responseHeadersJson,
    Expression<String>? responseBody,
    Expression<DateTime>? executedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (protocol != null) 'protocol': protocol,
      if (method != null) 'method': method,
      if (url != null) 'url': url,
      if (bodyType != null) 'body_type': bodyType,
      if (requestBody != null) 'request_body': requestBody,
      if (statusCode != null) 'status_code': statusCode,
      if (latencyMs != null) 'latency_ms': latencyMs,
      if (responseSizeBytes != null) 'response_size_bytes': responseSizeBytes,
      if (requestHeadersJson != null)
        'request_headers_json': requestHeadersJson,
      if (responseHeadersJson != null)
        'response_headers_json': responseHeadersJson,
      if (responseBody != null) 'response_body': responseBody,
      if (executedAt != null) 'executed_at': executedAt,
    });
  }

  RequestHistoryCompanion copyWith({
    Value<int>? id,
    Value<String>? protocol,
    Value<String>? method,
    Value<String>? url,
    Value<String>? bodyType,
    Value<String>? requestBody,
    Value<int?>? statusCode,
    Value<int>? latencyMs,
    Value<int>? responseSizeBytes,
    Value<String>? requestHeadersJson,
    Value<String>? responseHeadersJson,
    Value<String>? responseBody,
    Value<DateTime>? executedAt,
  }) {
    return RequestHistoryCompanion(
      id: id ?? this.id,
      protocol: protocol ?? this.protocol,
      method: method ?? this.method,
      url: url ?? this.url,
      bodyType: bodyType ?? this.bodyType,
      requestBody: requestBody ?? this.requestBody,
      statusCode: statusCode ?? this.statusCode,
      latencyMs: latencyMs ?? this.latencyMs,
      responseSizeBytes: responseSizeBytes ?? this.responseSizeBytes,
      requestHeadersJson: requestHeadersJson ?? this.requestHeadersJson,
      responseHeadersJson: responseHeadersJson ?? this.responseHeadersJson,
      responseBody: responseBody ?? this.responseBody,
      executedAt: executedAt ?? this.executedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (protocol.present) {
      map['protocol'] = Variable<String>(protocol.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (bodyType.present) {
      map['body_type'] = Variable<String>(bodyType.value);
    }
    if (requestBody.present) {
      map['request_body'] = Variable<String>(requestBody.value);
    }
    if (statusCode.present) {
      map['status_code'] = Variable<int>(statusCode.value);
    }
    if (latencyMs.present) {
      map['latency_ms'] = Variable<int>(latencyMs.value);
    }
    if (responseSizeBytes.present) {
      map['response_size_bytes'] = Variable<int>(responseSizeBytes.value);
    }
    if (requestHeadersJson.present) {
      map['request_headers_json'] = Variable<String>(requestHeadersJson.value);
    }
    if (responseHeadersJson.present) {
      map['response_headers_json'] = Variable<String>(
        responseHeadersJson.value,
      );
    }
    if (responseBody.present) {
      map['response_body'] = Variable<String>(responseBody.value);
    }
    if (executedAt.present) {
      map['executed_at'] = Variable<DateTime>(executedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestHistoryCompanion(')
          ..write('id: $id, ')
          ..write('protocol: $protocol, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('bodyType: $bodyType, ')
          ..write('requestBody: $requestBody, ')
          ..write('statusCode: $statusCode, ')
          ..write('latencyMs: $latencyMs, ')
          ..write('responseSizeBytes: $responseSizeBytes, ')
          ..write('requestHeadersJson: $requestHeadersJson, ')
          ..write('responseHeadersJson: $responseHeadersJson, ')
          ..write('responseBody: $responseBody, ')
          ..write('executedAt: $executedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CollectionsTable collections = $CollectionsTable(this);
  late final $ApiRequestsTable apiRequests = $ApiRequestsTable(this);
  late final $EnvironmentsTable environments = $EnvironmentsTable(this);
  late final $CustomPresetsTable customPresets = $CustomPresetsTable(this);
  late final $RequestHistoryTable requestHistory = $RequestHistoryTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    collections,
    apiRequests,
    environments,
    customPresets,
    requestHistory,
  ];
}

typedef $$CollectionsTableCreateCompanionBuilder =
    CollectionsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<String> iconName,
      Value<int> colorHex,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
    });
typedef $$CollectionsTableUpdateCompanionBuilder =
    CollectionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
      Value<String> iconName,
      Value<int> colorHex,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
    });

final class $$CollectionsTableReferences
    extends BaseReferences<_$AppDatabase, $CollectionsTable, Collection> {
  $$CollectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ApiRequestsTable, List<ApiRequest>>
  _apiRequestsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.apiRequests,
    aliasName: 'collections__id__api_requests__collection_id',
  );

  $$ApiRequestsTableProcessedTableManager get apiRequestsRefs {
    final manager = $$ApiRequestsTableTableManager(
      $_db,
      $_db.apiRequests,
    ).filter((f) => f.collectionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_apiRequestsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CollectionsTableFilterComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> apiRequestsRefs(
    Expression<bool> Function($$ApiRequestsTableFilterComposer f) f,
  ) {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableFilterComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CollectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CollectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);

  GeneratedColumn<int> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> apiRequestsRefs<T extends Object>(
    Expression<T> Function($$ApiRequestsTableAnnotationComposer a) f,
  ) {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableAnnotationComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CollectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CollectionsTable,
          Collection,
          $$CollectionsTableFilterComposer,
          $$CollectionsTableOrderingComposer,
          $$CollectionsTableAnnotationComposer,
          $$CollectionsTableCreateCompanionBuilder,
          $$CollectionsTableUpdateCompanionBuilder,
          (Collection, $$CollectionsTableReferences),
          Collection,
          PrefetchHooks Function({bool apiRequestsRefs})
        > {
  $$CollectionsTableTableManager(_$AppDatabase db, $CollectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CollectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CollectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CollectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<int> colorHex = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CollectionsCompanion(
                id: id,
                name: name,
                description: description,
                iconName: iconName,
                colorHex: colorHex,
                sortOrder: sortOrder,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<int> colorHex = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CollectionsCompanion.insert(
                id: id,
                name: name,
                description: description,
                iconName: iconName,
                colorHex: colorHex,
                sortOrder: sortOrder,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CollectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({apiRequestsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (apiRequestsRefs) db.apiRequests],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (apiRequestsRefs)
                    await $_getPrefetchedData<
                      Collection,
                      $CollectionsTable,
                      ApiRequest
                    >(
                      currentTable: table,
                      referencedTable: $$CollectionsTableReferences
                          ._apiRequestsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CollectionsTableReferences(
                            db,
                            table,
                            p0,
                          ).apiRequestsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.collectionId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CollectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CollectionsTable,
      Collection,
      $$CollectionsTableFilterComposer,
      $$CollectionsTableOrderingComposer,
      $$CollectionsTableAnnotationComposer,
      $$CollectionsTableCreateCompanionBuilder,
      $$CollectionsTableUpdateCompanionBuilder,
      (Collection, $$CollectionsTableReferences),
      Collection,
      PrefetchHooks Function({bool apiRequestsRefs})
    >;
typedef $$ApiRequestsTableCreateCompanionBuilder =
    ApiRequestsCompanion Function({
      Value<int> id,
      Value<int?> collectionId,
      required String name,
      Value<String> protocol,
      Value<String> method,
      required String url,
      Value<String> headersJson,
      Value<String> queryParamsJson,
      Value<String> bodyType,
      Value<String> rawSubType,
      Value<String> bodyContent,
      Value<String?> graphqlVariablesJson,
      Value<String> formFieldsJson,
      Value<String> authType,
      Value<String> authConfigJson,
      Value<int> sortOrder,
      Value<DateTime> updatedAt,
    });
typedef $$ApiRequestsTableUpdateCompanionBuilder =
    ApiRequestsCompanion Function({
      Value<int> id,
      Value<int?> collectionId,
      Value<String> name,
      Value<String> protocol,
      Value<String> method,
      Value<String> url,
      Value<String> headersJson,
      Value<String> queryParamsJson,
      Value<String> bodyType,
      Value<String> rawSubType,
      Value<String> bodyContent,
      Value<String?> graphqlVariablesJson,
      Value<String> formFieldsJson,
      Value<String> authType,
      Value<String> authConfigJson,
      Value<int> sortOrder,
      Value<DateTime> updatedAt,
    });

final class $$ApiRequestsTableReferences
    extends BaseReferences<_$AppDatabase, $ApiRequestsTable, ApiRequest> {
  $$ApiRequestsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CollectionsTable _collectionIdTable(_$AppDatabase db) => db
      .collections
      .createAlias('api_requests__collection_id__collections__id');

  $$CollectionsTableProcessedTableManager? get collectionId {
    final $_column = $_itemColumn<int>('collection_id');
    if ($_column == null) return null;
    final manager = $$CollectionsTableTableManager(
      $_db,
      $_db.collections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ApiRequestsTableFilterComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get protocol => $composableBuilder(
    column: $table.protocol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headersJson => $composableBuilder(
    column: $table.headersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get queryParamsJson => $composableBuilder(
    column: $table.queryParamsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyType => $composableBuilder(
    column: $table.bodyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawSubType => $composableBuilder(
    column: $table.rawSubType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyContent => $composableBuilder(
    column: $table.bodyContent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get graphqlVariablesJson => $composableBuilder(
    column: $table.graphqlVariablesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get formFieldsJson => $composableBuilder(
    column: $table.formFieldsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authType => $composableBuilder(
    column: $table.authType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authConfigJson => $composableBuilder(
    column: $table.authConfigJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CollectionsTableFilterComposer get collectionId {
    final $$CollectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableFilterComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ApiRequestsTableOrderingComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get protocol => $composableBuilder(
    column: $table.protocol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headersJson => $composableBuilder(
    column: $table.headersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get queryParamsJson => $composableBuilder(
    column: $table.queryParamsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyType => $composableBuilder(
    column: $table.bodyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawSubType => $composableBuilder(
    column: $table.rawSubType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyContent => $composableBuilder(
    column: $table.bodyContent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get graphqlVariablesJson => $composableBuilder(
    column: $table.graphqlVariablesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get formFieldsJson => $composableBuilder(
    column: $table.formFieldsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authType => $composableBuilder(
    column: $table.authType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authConfigJson => $composableBuilder(
    column: $table.authConfigJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CollectionsTableOrderingComposer get collectionId {
    final $$CollectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableOrderingComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ApiRequestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get protocol =>
      $composableBuilder(column: $table.protocol, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get headersJson => $composableBuilder(
    column: $table.headersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get queryParamsJson => $composableBuilder(
    column: $table.queryParamsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bodyType =>
      $composableBuilder(column: $table.bodyType, builder: (column) => column);

  GeneratedColumn<String> get rawSubType => $composableBuilder(
    column: $table.rawSubType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bodyContent => $composableBuilder(
    column: $table.bodyContent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get graphqlVariablesJson => $composableBuilder(
    column: $table.graphqlVariablesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get formFieldsJson => $composableBuilder(
    column: $table.formFieldsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get authType =>
      $composableBuilder(column: $table.authType, builder: (column) => column);

  GeneratedColumn<String> get authConfigJson => $composableBuilder(
    column: $table.authConfigJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CollectionsTableAnnotationComposer get collectionId {
    final $$CollectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ApiRequestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ApiRequestsTable,
          ApiRequest,
          $$ApiRequestsTableFilterComposer,
          $$ApiRequestsTableOrderingComposer,
          $$ApiRequestsTableAnnotationComposer,
          $$ApiRequestsTableCreateCompanionBuilder,
          $$ApiRequestsTableUpdateCompanionBuilder,
          (ApiRequest, $$ApiRequestsTableReferences),
          ApiRequest,
          PrefetchHooks Function({bool collectionId})
        > {
  $$ApiRequestsTableTableManager(_$AppDatabase db, $ApiRequestsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApiRequestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApiRequestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApiRequestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> collectionId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> protocol = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> headersJson = const Value.absent(),
                Value<String> queryParamsJson = const Value.absent(),
                Value<String> bodyType = const Value.absent(),
                Value<String> rawSubType = const Value.absent(),
                Value<String> bodyContent = const Value.absent(),
                Value<String?> graphqlVariablesJson = const Value.absent(),
                Value<String> formFieldsJson = const Value.absent(),
                Value<String> authType = const Value.absent(),
                Value<String> authConfigJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ApiRequestsCompanion(
                id: id,
                collectionId: collectionId,
                name: name,
                protocol: protocol,
                method: method,
                url: url,
                headersJson: headersJson,
                queryParamsJson: queryParamsJson,
                bodyType: bodyType,
                rawSubType: rawSubType,
                bodyContent: bodyContent,
                graphqlVariablesJson: graphqlVariablesJson,
                formFieldsJson: formFieldsJson,
                authType: authType,
                authConfigJson: authConfigJson,
                sortOrder: sortOrder,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> collectionId = const Value.absent(),
                required String name,
                Value<String> protocol = const Value.absent(),
                Value<String> method = const Value.absent(),
                required String url,
                Value<String> headersJson = const Value.absent(),
                Value<String> queryParamsJson = const Value.absent(),
                Value<String> bodyType = const Value.absent(),
                Value<String> rawSubType = const Value.absent(),
                Value<String> bodyContent = const Value.absent(),
                Value<String?> graphqlVariablesJson = const Value.absent(),
                Value<String> formFieldsJson = const Value.absent(),
                Value<String> authType = const Value.absent(),
                Value<String> authConfigJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ApiRequestsCompanion.insert(
                id: id,
                collectionId: collectionId,
                name: name,
                protocol: protocol,
                method: method,
                url: url,
                headersJson: headersJson,
                queryParamsJson: queryParamsJson,
                bodyType: bodyType,
                rawSubType: rawSubType,
                bodyContent: bodyContent,
                graphqlVariablesJson: graphqlVariablesJson,
                formFieldsJson: formFieldsJson,
                authType: authType,
                authConfigJson: authConfigJson,
                sortOrder: sortOrder,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ApiRequestsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({collectionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (collectionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.collectionId,
                                referencedTable: $$ApiRequestsTableReferences
                                    ._collectionIdTable(db),
                                referencedColumn: $$ApiRequestsTableReferences
                                    ._collectionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ApiRequestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ApiRequestsTable,
      ApiRequest,
      $$ApiRequestsTableFilterComposer,
      $$ApiRequestsTableOrderingComposer,
      $$ApiRequestsTableAnnotationComposer,
      $$ApiRequestsTableCreateCompanionBuilder,
      $$ApiRequestsTableUpdateCompanionBuilder,
      (ApiRequest, $$ApiRequestsTableReferences),
      ApiRequest,
      PrefetchHooks Function({bool collectionId})
    >;
typedef $$EnvironmentsTableCreateCompanionBuilder =
    EnvironmentsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> variablesJson,
      Value<bool> isActive,
    });
typedef $$EnvironmentsTableUpdateCompanionBuilder =
    EnvironmentsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> variablesJson,
      Value<bool> isActive,
    });

class $$EnvironmentsTableFilterComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variablesJson => $composableBuilder(
    column: $table.variablesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EnvironmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variablesJson => $composableBuilder(
    column: $table.variablesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EnvironmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get variablesJson => $composableBuilder(
    column: $table.variablesJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$EnvironmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EnvironmentsTable,
          Environment,
          $$EnvironmentsTableFilterComposer,
          $$EnvironmentsTableOrderingComposer,
          $$EnvironmentsTableAnnotationComposer,
          $$EnvironmentsTableCreateCompanionBuilder,
          $$EnvironmentsTableUpdateCompanionBuilder,
          (
            Environment,
            BaseReferences<_$AppDatabase, $EnvironmentsTable, Environment>,
          ),
          Environment,
          PrefetchHooks Function()
        > {
  $$EnvironmentsTableTableManager(_$AppDatabase db, $EnvironmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnvironmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnvironmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EnvironmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> variablesJson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => EnvironmentsCompanion(
                id: id,
                name: name,
                variablesJson: variablesJson,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> variablesJson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => EnvironmentsCompanion.insert(
                id: id,
                name: name,
                variablesJson: variablesJson,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EnvironmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EnvironmentsTable,
      Environment,
      $$EnvironmentsTableFilterComposer,
      $$EnvironmentsTableOrderingComposer,
      $$EnvironmentsTableAnnotationComposer,
      $$EnvironmentsTableCreateCompanionBuilder,
      $$EnvironmentsTableUpdateCompanionBuilder,
      (
        Environment,
        BaseReferences<_$AppDatabase, $EnvironmentsTable, Environment>,
      ),
      Environment,
      PrefetchHooks Function()
    >;
typedef $$CustomPresetsTableCreateCompanionBuilder =
    CustomPresetsCompanion Function({
      Value<int> id,
      required String category,
      required String label,
      required String keyText,
      required String valueText,
    });
typedef $$CustomPresetsTableUpdateCompanionBuilder =
    CustomPresetsCompanion Function({
      Value<int> id,
      Value<String> category,
      Value<String> label,
      Value<String> keyText,
      Value<String> valueText,
    });

class $$CustomPresetsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomPresetsTable> {
  $$CustomPresetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyText => $composableBuilder(
    column: $table.keyText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomPresetsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomPresetsTable> {
  $$CustomPresetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyText => $composableBuilder(
    column: $table.keyText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomPresetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomPresetsTable> {
  $$CustomPresetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get keyText =>
      $composableBuilder(column: $table.keyText, builder: (column) => column);

  GeneratedColumn<String> get valueText =>
      $composableBuilder(column: $table.valueText, builder: (column) => column);
}

class $$CustomPresetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomPresetsTable,
          CustomPreset,
          $$CustomPresetsTableFilterComposer,
          $$CustomPresetsTableOrderingComposer,
          $$CustomPresetsTableAnnotationComposer,
          $$CustomPresetsTableCreateCompanionBuilder,
          $$CustomPresetsTableUpdateCompanionBuilder,
          (
            CustomPreset,
            BaseReferences<_$AppDatabase, $CustomPresetsTable, CustomPreset>,
          ),
          CustomPreset,
          PrefetchHooks Function()
        > {
  $$CustomPresetsTableTableManager(_$AppDatabase db, $CustomPresetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomPresetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomPresetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomPresetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> keyText = const Value.absent(),
                Value<String> valueText = const Value.absent(),
              }) => CustomPresetsCompanion(
                id: id,
                category: category,
                label: label,
                keyText: keyText,
                valueText: valueText,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String category,
                required String label,
                required String keyText,
                required String valueText,
              }) => CustomPresetsCompanion.insert(
                id: id,
                category: category,
                label: label,
                keyText: keyText,
                valueText: valueText,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomPresetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomPresetsTable,
      CustomPreset,
      $$CustomPresetsTableFilterComposer,
      $$CustomPresetsTableOrderingComposer,
      $$CustomPresetsTableAnnotationComposer,
      $$CustomPresetsTableCreateCompanionBuilder,
      $$CustomPresetsTableUpdateCompanionBuilder,
      (
        CustomPreset,
        BaseReferences<_$AppDatabase, $CustomPresetsTable, CustomPreset>,
      ),
      CustomPreset,
      PrefetchHooks Function()
    >;
typedef $$RequestHistoryTableCreateCompanionBuilder =
    RequestHistoryCompanion Function({
      Value<int> id,
      required String protocol,
      required String method,
      required String url,
      Value<int?> statusCode,
      required int latencyMs,
      required int responseSizeBytes,
      required String requestHeadersJson,
      required String responseHeadersJson,
      required String responseBody,
      Value<DateTime> executedAt,
    });
typedef $$RequestHistoryTableUpdateCompanionBuilder =
    RequestHistoryCompanion Function({
      Value<int> id,
      Value<String> protocol,
      Value<String> method,
      Value<String> url,
      Value<int?> statusCode,
      Value<int> latencyMs,
      Value<int> responseSizeBytes,
      Value<String> requestHeadersJson,
      Value<String> responseHeadersJson,
      Value<String> responseBody,
      Value<DateTime> executedAt,
    });

class $$RequestHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $RequestHistoryTable> {
  $$RequestHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get protocol => $composableBuilder(
    column: $table.protocol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latencyMs => $composableBuilder(
    column: $table.latencyMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get responseSizeBytes => $composableBuilder(
    column: $table.responseSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseHeadersJson => $composableBuilder(
    column: $table.responseHeadersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RequestHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestHistoryTable> {
  $$RequestHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get protocol => $composableBuilder(
    column: $table.protocol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latencyMs => $composableBuilder(
    column: $table.latencyMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get responseSizeBytes => $composableBuilder(
    column: $table.responseSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseHeadersJson => $composableBuilder(
    column: $table.responseHeadersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RequestHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestHistoryTable> {
  $$RequestHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get protocol =>
      $composableBuilder(column: $table.protocol, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latencyMs =>
      $composableBuilder(column: $table.latencyMs, builder: (column) => column);

  GeneratedColumn<int> get responseSizeBytes => $composableBuilder(
    column: $table.responseSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responseHeadersJson => $composableBuilder(
    column: $table.responseHeadersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => column,
  );
}

class $$RequestHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RequestHistoryTable,
          RequestHistoryData,
          $$RequestHistoryTableFilterComposer,
          $$RequestHistoryTableOrderingComposer,
          $$RequestHistoryTableAnnotationComposer,
          $$RequestHistoryTableCreateCompanionBuilder,
          $$RequestHistoryTableUpdateCompanionBuilder,
          (
            RequestHistoryData,
            BaseReferences<
              _$AppDatabase,
              $RequestHistoryTable,
              RequestHistoryData
            >,
          ),
          RequestHistoryData,
          PrefetchHooks Function()
        > {
  $$RequestHistoryTableTableManager(
    _$AppDatabase db,
    $RequestHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> protocol = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<int?> statusCode = const Value.absent(),
                Value<int> latencyMs = const Value.absent(),
                Value<int> responseSizeBytes = const Value.absent(),
                Value<String> requestHeadersJson = const Value.absent(),
                Value<String> responseHeadersJson = const Value.absent(),
                Value<String> responseBody = const Value.absent(),
                Value<DateTime> executedAt = const Value.absent(),
              }) => RequestHistoryCompanion(
                id: id,
                protocol: protocol,
                method: method,
                url: url,
                statusCode: statusCode,
                latencyMs: latencyMs,
                responseSizeBytes: responseSizeBytes,
                requestHeadersJson: requestHeadersJson,
                responseHeadersJson: responseHeadersJson,
                responseBody: responseBody,
                executedAt: executedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String protocol,
                required String method,
                required String url,
                Value<int?> statusCode = const Value.absent(),
                required int latencyMs,
                required int responseSizeBytes,
                required String requestHeadersJson,
                required String responseHeadersJson,
                required String responseBody,
                Value<DateTime> executedAt = const Value.absent(),
              }) => RequestHistoryCompanion.insert(
                id: id,
                protocol: protocol,
                method: method,
                url: url,
                statusCode: statusCode,
                latencyMs: latencyMs,
                responseSizeBytes: responseSizeBytes,
                requestHeadersJson: requestHeadersJson,
                responseHeadersJson: responseHeadersJson,
                responseBody: responseBody,
                executedAt: executedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RequestHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RequestHistoryTable,
      RequestHistoryData,
      $$RequestHistoryTableFilterComposer,
      $$RequestHistoryTableOrderingComposer,
      $$RequestHistoryTableAnnotationComposer,
      $$RequestHistoryTableCreateCompanionBuilder,
      $$RequestHistoryTableUpdateCompanionBuilder,
      (
        RequestHistoryData,
        BaseReferences<_$AppDatabase, $RequestHistoryTable, RequestHistoryData>,
      ),
      RequestHistoryData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CollectionsTableTableManager get collections =>
      $$CollectionsTableTableManager(_db, _db.collections);
  $$ApiRequestsTableTableManager get apiRequests =>
      $$ApiRequestsTableTableManager(_db, _db.apiRequests);
  $$EnvironmentsTableTableManager get environments =>
      $$EnvironmentsTableTableManager(_db, _db.environments);
  $$CustomPresetsTableTableManager get customPresets =>
      $$CustomPresetsTableTableManager(_db, _db.customPresets);
  $$RequestHistoryTableTableManager get requestHistory =>
      $$RequestHistoryTableTableManager(_db, _db.requestHistory);
}
