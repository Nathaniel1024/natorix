import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Collections extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get iconName => text().withDefault(const Constant('folder'))();
  IntColumn get colorHex => integer().withDefault(const Constant(0xFF17C3B2))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class ApiRequests extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get collectionId =>
      integer().nullable().references(Collections, #id)();
  TextColumn get name => text()();
  TextColumn get protocol => text().withDefault(const Constant('http'))();
  TextColumn get method => text().withDefault(const Constant('GET'))();
  TextColumn get url => text()();
  TextColumn get headersJson => text().withDefault(const Constant('[]'))();
  TextColumn get queryParamsJson => text().withDefault(const Constant('[]'))();
  TextColumn get bodyType => text().withDefault(const Constant('none'))();
  TextColumn get rawSubType => text().withDefault(const Constant('text'))();
  TextColumn get bodyContent => text().withDefault(const Constant(''))();
  TextColumn get graphqlVariablesJson => text().nullable()();
  TextColumn get formFieldsJson => text().withDefault(const Constant('[]'))();
  TextColumn get authType => text().withDefault(const Constant('none'))();
  TextColumn get authConfigJson => text().withDefault(const Constant('{}'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Environments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get variablesJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
}

class CustomPresets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get category => text()();
  TextColumn get label => text()();
  TextColumn get keyText => text()();
  TextColumn get valueText => text()();
}

class RequestHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get protocol => text()();
  TextColumn get method => text()();
  TextColumn get url => text()();
  TextColumn get bodyType => text().withDefault(const Constant('none'))();
  TextColumn get requestBody => text().withDefault(const Constant(''))();
  IntColumn get statusCode => integer().nullable()();
  IntColumn get latencyMs => integer()();
  IntColumn get responseSizeBytes => integer()();
  TextColumn get requestHeadersJson => text()();
  TextColumn get responseHeadersJson => text()();
  TextColumn get responseBody => text()();
  DateTimeColumn get executedAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(
  tables: [
    Collections,
    ApiRequests,
    Environments,
    CustomPresets,
    RequestHistory,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(requestHistory, requestHistory.bodyType);
        await migrator.addColumn(requestHistory, requestHistory.requestBody);
      }
    },
  );

  Stream<List<Collection>> watchCollections() {
    return (select(
      collections,
    )..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).watch();
  }

  Stream<List<ApiRequest>> watchRequestsByCollection(int? collectionId) {
    final query = select(apiRequests)
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]);
    if (collectionId == null) {
      query.where((tbl) => tbl.collectionId.isNull());
    } else {
      query.where((tbl) => tbl.collectionId.equals(collectionId));
    }
    return query.watch();
  }

  Stream<List<Environment>> watchEnvironments() => (select(
    environments,
  )..orderBy([(t) => OrderingTerm.asc(t.name)])).watch();

  Stream<List<CustomPreset>> watchPresetsByCategory(String category) {
    return (select(customPresets)
          ..where((tbl) => tbl.category.equals(category))
          ..orderBy([(t) => OrderingTerm.asc(t.label)]))
        .watch();
  }

  Stream<List<RequestHistoryData>> watchHistory() {
    return (select(
      requestHistory,
    )..orderBy([(t) => OrderingTerm.desc(t.executedAt)])).watch();
  }

  Future<int> upsertCollection(CollectionsCompanion value) {
    return into(collections).insertOnConflictUpdate(value);
  }

  Future<int> upsertRequest(ApiRequestsCompanion value) {
    return into(apiRequests).insertOnConflictUpdate(value);
  }

  Future<int> upsertEnvironment(EnvironmentsCompanion value) {
    return into(environments).insertOnConflictUpdate(value);
  }

  Future<int> upsertPreset(CustomPresetsCompanion value) {
    return into(customPresets).insertOnConflictUpdate(value);
  }

  Future<int> addHistory(RequestHistoryCompanion value) {
    return into(requestHistory).insert(value);
  }

  Future<void> deleteHistoryEntry(int id) {
    return (delete(requestHistory)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> deleteHistoryEntries(Iterable<int> ids) async {
    final values = ids.toList(growable: false);
    if (values.isEmpty) return;
    await (delete(requestHistory)..where((tbl) => tbl.id.isIn(values))).go();
  }

  Future<void> setActiveEnvironment(int id) async {
    await transaction(() async {
      await update(
        environments,
      ).write(const EnvironmentsCompanion(isActive: Value(false)));
      await (update(environments)..where((tbl) => tbl.id.equals(id))).write(
        const EnvironmentsCompanion(isActive: Value(true)),
      );
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(path.join(dir.path, 'natorix.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
