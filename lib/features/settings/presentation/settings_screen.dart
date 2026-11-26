import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/models/key_value_item.dart';
import '../../../core/theme/natorix_colors.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/theme/theme_settings.dart';
import '../../../core/widgets/key_value_crud_editor.dart';

const kDeveloperName = 'Nathaniel Dante';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(themeSettingsProvider);
    final controller = ref.read(themeSettingsProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Text('Theme Studio', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                DropdownButtonFormField<NatorixThemeMode>(
                  initialValue: settings.mode,
                  decoration: const InputDecoration(labelText: 'Theme Mode'),
                  items: NatorixThemeMode.values
                      .map(
                        (mode) => DropdownMenuItem(
                          value: mode,
                          child: Text(_toTitleCase(mode.name)),
                        ),
                      )
                      .toList(),
                  onChanged: (mode) {
                    if (mode != null) controller.setThemeMode(mode);
                  },
                ),
                SwitchListTile(
                  value: settings.useAmoled,
                  onChanged: settings.mode == NatorixThemeMode.light
                      ? null
                      : controller.setAmoled,
                  title: const Text('Pure AMOLED Pitch-Black'),
                  subtitle: const Text(
                    'Use #000000 dark surfaces with subtle teal contrast.',
                  ),
                ),
                SwitchListTile(
                  value: settings.useCustomSeed,
                  onChanged: controller.setCustomSeed,
                  title: const Text('Custom Accent Override'),
                  subtitle: const Text(
                    'Use ColorScheme.fromSeed instead of default Natorix palette.',
                  ),
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    _seedChip(context, ref, NatorixColors.cyberTeal),
                    _seedChip(context, ref, NatorixColors.deepIndigoSlate),
                    _seedChip(context, ref, NatorixColors.mutedGold),
                    _seedChip(context, ref, const Color(0xFFE91E63)),
                    _seedChip(context, ref, const Color(0xFF3F51B5)),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text('Editor & Network', style: Theme.of(context).textTheme.titleLarge),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Editor Font Size'),
                  subtitle: Slider(
                    value: settings.editorFontSize,
                    min: 11,
                    max: 18,
                    divisions: 7,
                    label: settings.editorFontSize.toStringAsFixed(0),
                    onChanged: controller.setEditorFontSize,
                  ),
                ),
                SwitchListTile(
                  value: settings.wrapLines,
                  onChanged: controller.setWrapLines,
                  title: const Text('Wrap Long Lines'),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Default Request Timeout'),
                  subtitle: Slider(
                    value: settings.defaultTimeoutSeconds.toDouble(),
                    min: 5,
                    max: 120,
                    divisions: 23,
                    label: '${settings.defaultTimeoutSeconds}s',
                    onChanged: (value) =>
                        controller.setTimeoutSeconds(value.toInt()),
                  ),
                ),
                SwitchListTile(
                  value: settings.followRedirects,
                  onChanged: controller.setFollowRedirects,
                  title: const Text('Follow Redirects'),
                ),
                SwitchListTile(
                  value: settings.verifySsl,
                  onChanged: controller.setVerifySsl,
                  title: const Text('SSL Certificate Verification'),
                ),
                SwitchListTile(
                  value: settings.mascotAnimations,
                  onChanged: controller.setMascotAnimations,
                  title: const Text('Natorix Mood Animations'),
                ),
                TextFormField(
                  initialValue: settings.defaultUserAgent,
                  decoration: const InputDecoration(
                    labelText: 'Default User-Agent',
                  ),
                  onChanged: controller.setUserAgent,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text('Environments', style: Theme.of(context).textTheme.titleLarge),
        Consumer(
          builder: (context, ref, _) {
            final db = ref.watch(databaseProvider);
            final asyncEnvironments = ref.watch(environmentsStreamProvider);
            return Card(
              child: asyncEnvironments.when(
                data: (environments) {
                  return Column(
                    children: [
                      for (final env in environments)
                        ListTile(
                          title: Text(env.name),
                          subtitle: Text(env.isActive ? 'Active' : 'Inactive'),
                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              IconButton(
                                onPressed: () =>
                                    db.setActiveEnvironment(env.id),
                                icon: const Icon(Icons.check_circle_outline),
                              ),
                              IconButton(
                                onPressed: () =>
                                    _editEnvironment(context, db, env),
                                icon: const Icon(Icons.edit),
                              ),
                              IconButton(
                                onPressed: () =>
                                    _deleteEnvironment(context, db, env),
                                icon: const Icon(Icons.delete_outline),
                                tooltip: 'Delete environment',
                              ),
                            ],
                          ),
                        ),
                      TextButton.icon(
                        onPressed: () async {
                          await db
                              .into(db.environments)
                              .insert(
                                EnvironmentsCompanion.insert(
                                  name: 'New Environment',
                                  variablesJson: Value(
                                    EnvVariable.encodeList([
                                      EnvVariable(
                                        key: 'base_url',
                                        value:
                                            'https://jsonplaceholder.typicode.com',
                                      ),
                                    ]),
                                  ),
                                ),
                              );
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('Add Environment'),
                      ),
                    ],
                  );
                },
                loading: () => const Padding(
                  padding: EdgeInsets.all(12),
                  child: LinearProgressIndicator(),
                ),
                error: (error, _) => Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text('Error: $error'),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        Text(
          'Backup & Portability',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _exportBackup(context, ref),
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Export JSON Backup'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _importBackup(context, ref),
                    icon: const Icon(Icons.download),
                    label: const Text('Import JSON Backup'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text('About this app', style: Theme.of(context).textTheme.titleLarge),
        Card(
          child: ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About this app'),
            subtitle: const Text('View app details and developer credits'),
            onTap: () => _showAboutDialog(context),
          ),
        ),
      ],
    );
  }

  String _toTitleCase(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1).toLowerCase();
  }

  Future<void> _showAboutDialog(BuildContext context) async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (!context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('About this app'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Align(
                alignment: Alignment.center,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  child: Image(
                    image: AssetImage('assets/icon/natorix_icon.png'),
                    width: 88,
                    height: 88,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text('Natorix', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text('Version: ${packageInfo.version}'),
              Text('Build number: ${packageInfo.buildNumber}'),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              const Text('Licensed under the Apache License 2.0'),
              const SizedBox(height: 8),
              Text('Developer', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 4),
              const Text(kDeveloperName),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                showLicensePage(
                  context: context,
                  applicationName: 'Natorix',
                  applicationVersion: packageInfo.version,
                );
              },
              child: const Text('Open-Source Licenses'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _editEnvironment(
    BuildContext context,
    AppDatabase db,
    Environment env,
  ) async {
    final variables = EnvVariable.decodeList(env.variablesJson)
        .map(
          (item) => KeyValueItem(
            id: item.id,
            key: item.key,
            value: item.value,
            enabled: item.enabled,
            description: item.isSecret ? 'secret' : null,
          ),
        )
        .toList();

    final nameController = TextEditingController(text: env.name);
    List<KeyValueItem> local = variables;

    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Environment'),
          content: SizedBox(
            width: 560,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                  const SizedBox(height: 8),
                  StatefulBuilder(
                    builder: (context, setLocalState) {
                      return KeyValueCrudEditor(
                        items: local,
                        onChanged: (items) =>
                            setLocalState(() => local = items),
                        showDescription: true,
                        stackKeyValueFields: true,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final envVars = local
                    .map(
                      (item) => EnvVariable(
                        id: item.id,
                        key: item.key,
                        value: item.value,
                        enabled: item.enabled,
                        isSecret: item.description == 'secret',
                      ),
                    )
                    .toList();

                await (db.update(
                  db.environments,
                )..where((tbl) => tbl.id.equals(env.id))).write(
                  EnvironmentsCompanion(
                    name: Value(nameController.text),
                    variablesJson: Value(EnvVariable.encodeList(envVars)),
                  ),
                );

                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteEnvironment(
    BuildContext context,
    AppDatabase db,
    Environment env,
  ) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Environment'),
          content: Text('Delete "${env.name}"? This cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true) return;

    await (db.delete(db.environments)..where((tbl) => tbl.id.equals(env.id))).go();
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Deleted "${env.name}"')));
  }

  Widget _seedChip(BuildContext context, WidgetRef ref, Color color) {
    return GestureDetector(
      onTap: () {
        final controller = ref.read(themeSettingsProvider.notifier);
        controller.setCustomSeed(true);
        controller.setSeedColor(color);
      },
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
      ),
    );
  }

  Future<void> _exportBackup(BuildContext context, WidgetRef ref) async {
    final db = ref.read(databaseProvider);
    final payload = await _dumpDb(db);
    final json = const JsonEncoder.withIndent('  ').convert(payload);

    final saveUri = await FilePicker.saveFile(
      dialogTitle: 'Export Natorix backup',
      fileName: 'natorix_backup.json',
      bytes: Uint8List.fromList(utf8.encode(json)),
    );

    if (saveUri != null) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Backup exported to $saveUri')));
      }
    }
  }

  Future<void> _importBackup(BuildContext context, WidgetRef ref) async {
    final picked = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (picked.isEmpty) return;

    final file = picked.first;
    final source = file.path != null
        ? await File(file.path!).readAsString()
        : utf8.decode(await file.readAsBytes());
    if (source.isEmpty) return;
    final parsed = jsonDecode(source) as Map<String, dynamic>;
    final db = ref.read(databaseProvider);

    await db.transaction(() async {
      await db.delete(db.collections).go();
      await db.delete(db.apiRequests).go();
      await db.delete(db.environments).go();
      await db.delete(db.customPresets).go();

      for (final row in (parsed['collections'] as List? ?? <dynamic>[])) {
        await db
            .into(db.collections)
            .insert(
              CollectionsCompanion.insert(
                name: row['name'] as String,
                description: Value(row['description'] as String?),
                iconName: Value((row['iconName'] as String?) ?? 'folder'),
                colorHex: Value((row['colorHex'] as int?) ?? 0xFF17C3B2),
                sortOrder: Value((row['sortOrder'] as int?) ?? 0),
              ),
            );
      }

      for (final row in (parsed['apiRequests'] as List? ?? <dynamic>[])) {
        await db
            .into(db.apiRequests)
            .insert(
              ApiRequestsCompanion.insert(
                collectionId: Value(row['collectionId'] as int?),
                name: row['name'] as String,
                protocol: Value((row['protocol'] as String?) ?? 'http'),
                method: Value((row['method'] as String?) ?? 'GET'),
                url: row['url'] as String,
                headersJson: Value((row['headersJson'] as String?) ?? '[]'),
                queryParamsJson: Value(
                  (row['queryParamsJson'] as String?) ?? '[]',
                ),
                bodyType: Value((row['bodyType'] as String?) ?? 'none'),
                rawSubType: Value((row['rawSubType'] as String?) ?? 'text'),
                bodyContent: Value((row['bodyContent'] as String?) ?? ''),
                graphqlVariablesJson: Value(
                  row['graphqlVariablesJson'] as String?,
                ),
                formFieldsJson: Value(
                  (row['formFieldsJson'] as String?) ?? '[]',
                ),
                authType: Value((row['authType'] as String?) ?? 'none'),
                authConfigJson: Value(
                  (row['authConfigJson'] as String?) ?? '{}',
                ),
                sortOrder: Value((row['sortOrder'] as int?) ?? 0),
                updatedAt: Value(DateTime.now()),
              ),
            );
      }

      for (final row in (parsed['environments'] as List? ?? <dynamic>[])) {
        await db
            .into(db.environments)
            .insert(
              EnvironmentsCompanion.insert(
                name: row['name'] as String,
                variablesJson: Value((row['variablesJson'] as String?) ?? '[]'),
                isActive: Value((row['isActive'] as bool?) ?? false),
              ),
            );
      }

      for (final row in (parsed['customPresets'] as List? ?? <dynamic>[])) {
        await db
            .into(db.customPresets)
            .insert(
              CustomPresetsCompanion.insert(
                category: row['category'] as String,
                label: row['label'] as String,
                keyText: row['keyText'] as String,
                valueText: row['valueText'] as String,
              ),
            );
      }
    });

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Backup imported successfully')),
      );
    }
  }

  Future<Map<String, dynamic>> _dumpDb(AppDatabase db) async {
    final collectionsRows = await db.select(db.collections).get();
    final requestsRows = await db.select(db.apiRequests).get();
    final environmentsRows = await db.select(db.environments).get();
    final presetsRows = await db.select(db.customPresets).get();

    return <String, dynamic>{
      'collections': collectionsRows
          .map(
            (row) => {
              'id': row.id,
              'name': row.name,
              'description': row.description,
              'iconName': row.iconName,
              'colorHex': row.colorHex,
              'sortOrder': row.sortOrder,
              'createdAt': row.createdAt.toIso8601String(),
            },
          )
          .toList(),
      'apiRequests': requestsRows
          .map(
            (row) => {
              'id': row.id,
              'collectionId': row.collectionId,
              'name': row.name,
              'protocol': row.protocol,
              'method': row.method,
              'url': row.url,
              'headersJson': row.headersJson,
              'queryParamsJson': row.queryParamsJson,
              'bodyType': row.bodyType,
              'rawSubType': row.rawSubType,
              'bodyContent': row.bodyContent,
              'graphqlVariablesJson': row.graphqlVariablesJson,
              'formFieldsJson': row.formFieldsJson,
              'authType': row.authType,
              'authConfigJson': row.authConfigJson,
              'sortOrder': row.sortOrder,
              'updatedAt': row.updatedAt.toIso8601String(),
            },
          )
          .toList(),
      'environments': environmentsRows
          .map(
            (row) => {
              'id': row.id,
              'name': row.name,
              'variablesJson': row.variablesJson,
              'isActive': row.isActive,
            },
          )
          .toList(),
      'customPresets': presetsRows
          .map(
            (row) => {
              'id': row.id,
              'category': row.category,
              'label': row.label,
              'keyText': row.keyText,
              'valueText': row.valueText,
            },
          )
          .toList(),
      'exportedAt': DateTime.now().toIso8601String(),
    };
  }
}
