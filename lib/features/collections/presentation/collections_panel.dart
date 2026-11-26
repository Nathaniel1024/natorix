import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/models/key_value_item.dart';
import '../../workspace/application/active_tabs_provider.dart';
import 'template_catalog_sheet.dart';

enum _HistoryMenuAction { openInNewTab, saveToCollection, delete }

class CollectionsPanel extends ConsumerStatefulWidget {
  const CollectionsPanel({super.key});

  @override
  ConsumerState<CollectionsPanel> createState() => _CollectionsPanelState();
}

class _CollectionsPanelState extends ConsumerState<CollectionsPanel> {
  final Set<int> _selectedHistoryIds = <int>{};
  List<int> _visibleHistoryIds = const <int>[];

  bool get _isSelectingHistory => _selectedHistoryIds.isNotEmpty;
  bool get _allVisibleHistorySelected =>
      _visibleHistoryIds.isNotEmpty &&
      _visibleHistoryIds.every(_selectedHistoryIds.contains);

  @override
  Widget build(BuildContext context) {
    final asyncCollections = ref.watch(collectionsStreamProvider);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Collections',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            FilledButton.icon(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const FractionallySizedBox(
                  heightFactor: 0.86,
                  child: TemplateCatalogSheet(),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text('New'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView(
            children: [
              asyncCollections.when(
                data: (collections) {
                  if (collections.isEmpty) {
                    return const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'No collections yet. Create one from template.',
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: [
                      for (final collection in collections)
                        Card(
                          child: ExpansionTile(
                            title: Text(collection.name),
                            subtitle: collection.description == null
                                ? null
                                : Text(collection.description!),
                            childrenPadding: const EdgeInsets.fromLTRB(
                              16,
                              0,
                              16,
                              10,
                            ),
                            children: [
                              Consumer(
                                builder: (context, ref, _) {
                                  final requests = ref.watch(
                                    requestsByCollectionProvider(collection.id),
                                  );
                                  return requests.when(
                                    data: (requestRows) {
                                      return Column(
                                        children: [
                                          for (final request in requestRows)
                                            ListTile(
                                              dense: true,
                                              contentPadding: EdgeInsets.zero,
                                              leading: Text(request.method),
                                              title: Text(request.name),
                                              subtitle: Text(
                                                request.url,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              trailing: const Icon(
                                                Icons.open_in_new,
                                                size: 16,
                                              ),
                                            ),
                                        ],
                                      );
                                    },
                                    loading: () =>
                                        const LinearProgressIndicator(),
                                    error: (error, _) => Text('Error: $error'),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                    ],
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(child: Text('Error: $error')),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _isSelectingHistory
                          ? 'Recent History (${_selectedHistoryIds.length} selected)'
                          : 'Recent History',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  if (_isSelectingHistory) ...[
                    TextButton.icon(
                      onPressed: _toggleSelectAllVisibleHistory,
                      icon: Icon(
                        _allVisibleHistorySelected
                            ? Icons.remove_done
                            : Icons.done_all,
                      ),
                      label: Text(
                        _allVisibleHistorySelected
                            ? 'Deselect all visible'
                            : 'Select all visible',
                      ),
                    ),
                    IconButton(
                      tooltip: 'Delete selected history',
                      onPressed: () => _deleteSelectedHistory(context),
                      icon: const Icon(Icons.delete_outline),
                    ),
                    IconButton(
                      tooltip: 'Cancel selection',
                      onPressed: _clearHistorySelection,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ],
              ),
              if (!_isSelectingHistory)
                Padding(
                  padding: const EdgeInsets.only(top: 2, bottom: 6),
                  child: Row(
                    children: const [
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text('Long-press an item to multi-select.'),
                      ),
                    ],
                  ),
                ),
              Consumer(
                builder: (context, ref, _) {
                  final history = ref.watch(historyStreamProvider);
                  return history.when(
                    data: (entries) {
                      _visibleHistoryIds = entries
                          .take(10)
                          .map((entry) => entry.id)
                          .toList(growable: false);

                      if (_selectedHistoryIds.isNotEmpty) {
                        _selectedHistoryIds.removeWhere(
                          (id) => !_visibleHistoryIds.contains(id),
                        );
                      }

                      if (entries.isEmpty) {
                        return const Card(
                          child: ListTile(
                            title: Text('No request history yet.'),
                          ),
                        );
                      }
                      return Column(
                        children: [
                          for (final entry in entries.take(10))
                            Card(
                              child: ListTile(
                                onTap: () {
                                  if (_isSelectingHistory) {
                                    _toggleHistorySelection(entry.id);
                                    return;
                                  }
                                  ref
                                      .read(activeTabsProvider)
                                      .openHistoryInNewTab(entry);
                                },
                                onLongPress: () =>
                                    _startOrToggleHistorySelection(entry.id),
                                title: Text('${entry.method} ${entry.url}'),
                                subtitle: Text(
                                  '${entry.statusCode ?? '--'} • ${entry.latencyMs} ms • '
                                  '${DateFormat('yyyy-MM-dd HH:mm:ss').format(entry.executedAt)}',
                                ),
                                leading: _isSelectingHistory
                                    ? Checkbox(
                                        value: _selectedHistoryIds.contains(
                                          entry.id,
                                        ),
                                        onChanged: (_) =>
                                            _toggleHistorySelection(entry.id),
                                      )
                                    : null,
                                trailing: _isSelectingHistory
                                    ? null
                                    : PopupMenuButton<_HistoryMenuAction>(
                                        onSelected: (value) => _onHistoryAction(
                                          context,
                                          ref,
                                          entry,
                                          value,
                                        ),
                                        itemBuilder: (context) => const [
                                          PopupMenuItem(
                                            value:
                                                _HistoryMenuAction.openInNewTab,
                                            child: Text('Open in New Tab'),
                                          ),
                                          PopupMenuItem(
                                            value: _HistoryMenuAction
                                                .saveToCollection,
                                            child: Text('Save to Collection'),
                                          ),
                                          PopupMenuItem(
                                            value: _HistoryMenuAction.delete,
                                            child: Text('Delete'),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                        ],
                      );
                    },
                    loading: () => const LinearProgressIndicator(),
                    error: (error, _) => Text('Error: $error'),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _startOrToggleHistorySelection(int historyId) {
    setState(() {
      _selectedHistoryIds.add(historyId);
    });
  }

  void _toggleHistorySelection(int historyId) {
    setState(() {
      if (_selectedHistoryIds.contains(historyId)) {
        _selectedHistoryIds.remove(historyId);
      } else {
        _selectedHistoryIds.add(historyId);
      }
    });
  }

  void _clearHistorySelection() {
    setState(_selectedHistoryIds.clear);
  }

  void _toggleSelectAllVisibleHistory() {
    if (_visibleHistoryIds.isEmpty) return;
    setState(() {
      if (_allVisibleHistorySelected) {
        _selectedHistoryIds.removeWhere(_visibleHistoryIds.contains);
      } else {
        _selectedHistoryIds.addAll(_visibleHistoryIds);
      }
    });
  }

  Future<void> _deleteSelectedHistory(BuildContext context) async {
    final ids = _selectedHistoryIds.toList(growable: false);
    if (ids.isEmpty) return;

    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete selected history?'),
          content: Text(
            'This will delete ${ids.length} history entr${ids.length == 1 ? 'y' : 'ies'}.',
          ),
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

    if (shouldDelete != true || !mounted) return;

    await ref.read(databaseProvider).deleteHistoryEntries(ids);
    if (!mounted) return;
    setState(_selectedHistoryIds.clear);
    ScaffoldMessenger.of(this.context).showSnackBar(
      SnackBar(
        content: Text(
          'Deleted ${ids.length} history entr${ids.length == 1 ? 'y' : 'ies'}',
        ),
      ),
    );
  }

  Future<void> _onHistoryAction(
    BuildContext context,
    WidgetRef ref,
    RequestHistoryData entry,
    _HistoryMenuAction action,
  ) async {
    switch (action) {
      case _HistoryMenuAction.openInNewTab:
        ref.read(activeTabsProvider).openHistoryInNewTab(entry);
        return;
      case _HistoryMenuAction.saveToCollection:
        await _saveToCollection(context, ref, entry);
        return;
      case _HistoryMenuAction.delete:
        await ref.read(databaseProvider).deleteHistoryEntry(entry.id);
        return;
    }
  }

  Future<void> _saveToCollection(
    BuildContext context,
    WidgetRef ref,
    RequestHistoryData entry,
  ) async {
    final db = ref.read(databaseProvider);
    final collections = await db.select(db.collections).get();
    if (!context.mounted) return;

    final nameController = TextEditingController(
      text: '${entry.method} ${entry.url}',
    );
    int? selectedCollectionId;

    final approved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Save to Collection'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Request Name',
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<int?>(
                    initialValue: selectedCollectionId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Collection'),
                    items: [
                      const DropdownMenuItem<int?>(
                        value: null,
                        child: Text('No Collection (Unsorted)'),
                      ),
                      ...collections.map(
                        (collection) => DropdownMenuItem<int?>(
                          value: collection.id,
                          child: Text(collection.name),
                        ),
                      ),
                    ],
                    onChanged: (value) =>
                        setState(() => selectedCollectionId = value),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    if (approved != true) return;

    final parsedHeaders = _historyHeadersToRequestHeaders(
      entry.requestHeadersJson,
    );
    await db
        .into(db.apiRequests)
        .insert(
          ApiRequestsCompanion.insert(
            collectionId: Value(selectedCollectionId),
            name: nameController.text.trim().isEmpty
                ? '${entry.method} ${entry.url}'
                : nameController.text.trim(),
            protocol: Value(entry.protocol),
            method: Value(entry.method),
            url: entry.url,
            headersJson: Value(KeyValueItem.encodeList(parsedHeaders)),
            bodyType: Value(entry.bodyType),
            bodyContent: Value(entry.requestBody),
            updatedAt: Value(DateTime.now()),
          ),
        );

    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Saved to collection')));
    }
  }

  List<KeyValueItem> _historyHeadersToRequestHeaders(String json) {
    try {
      final decoded = jsonDecode(json);
      if (decoded is! Map) return const <KeyValueItem>[];
      return decoded.entries
          .map(
            (entry) => KeyValueItem(
              key: entry.key.toString(),
              value: entry.value is List
                  ? (entry.value as List).join(', ')
                  : '${entry.value ?? ''}',
            ),
          )
          .toList(growable: false);
    } catch (_) {
      return const <KeyValueItem>[];
    }
  }
}
