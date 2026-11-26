import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final collectionsStreamProvider = StreamProvider((ref) {
  return ref.watch(databaseProvider).watchCollections();
});

final environmentsStreamProvider = StreamProvider((ref) {
  return ref.watch(databaseProvider).watchEnvironments();
});

final historyStreamProvider = StreamProvider((ref) {
  return ref.watch(databaseProvider).watchHistory();
});

final requestsByCollectionProvider = StreamProvider.family((ref, int? collectionId) {
  return ref.watch(databaseProvider).watchRequestsByCollection(collectionId);
});
