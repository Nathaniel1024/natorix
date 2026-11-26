import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_provider.dart';
import 'template_seeder_service.dart';

final templateSeederProvider = Provider<TemplateSeederService>((ref) {
  return TemplateSeederService(ref.watch(databaseProvider));
});
