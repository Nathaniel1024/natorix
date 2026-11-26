import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/key_value_item.dart';

class KeyValueCrudEditor extends StatelessWidget {
  const KeyValueCrudEditor({
    super.key,
    required this.items,
    required this.onChanged,
    this.showDescription = false,
    this.allowReorder = true,
    this.suggestedKeys = const <String>[],
    this.stackKeyValueFields = false,
    this.showInlineDeleteAction = false,
  });

  final List<KeyValueItem> items;
  final ValueChanged<List<KeyValueItem>> onChanged;
  final bool showDescription;
  final bool allowReorder;
  final List<String> suggestedKeys;
  final bool stackKeyValueFields;
  final bool showInlineDeleteAction;

  static const _sectionGap = SizedBox(height: 10);

  @override
  Widget build(BuildContext context) {
    final body = allowReorder
        ? ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            onReorder: (oldIndex, newIndex) {
              final next = [...items];
              if (newIndex > oldIndex) newIndex--;
              final moved = next.removeAt(oldIndex);
              next.insert(newIndex, moved);
              onChanged(next);
            },
            itemBuilder: (context, index) =>
                _row(context, index, key: ValueKey(items[index].id)),
          )
        : Column(
            children: [
              for (int index = 0; index < items.length; index++)
                _row(context, index),
            ],
          );

    return Column(
      children: [
        body,
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => onChanged([...items, KeyValueItem()]),
            icon: const Icon(Icons.add),
            label: const Text('Add'),
          ),
        ),
      ],
    );
  }

  Widget _row(BuildContext context, int index, {Key? key}) {
    final item = items[index];
    return Dismissible(
      key: key ?? ValueKey('${item.id}-dismiss'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        final next = [...items]..removeAt(index);
        onChanged(next);
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        color: Theme.of(context).colorScheme.errorContainer,
        child: const Icon(Icons.delete),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (stackKeyValueFields)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: item.enabled,
                          onChanged: (value) => _update(
                            index,
                            item.copyWith(enabled: value ?? true),
                          ),
                        ),
                        Text(
                          'Enabled',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () => _copyToClipboard(context, item),
                          tooltip: 'Copy to clipboard',
                          icon: const Icon(Icons.content_copy),
                        ),
                        if (showInlineDeleteAction)
                          IconButton(
                            onPressed: () => _deleteAt(index),
                            tooltip: 'Delete row',
                            icon: const Icon(Icons.delete_outline),
                          ),
                      ],
                    ),
                    TextFormField(
                      initialValue: item.key,
                      decoration: const InputDecoration(labelText: 'Key'),
                      onChanged: (value) =>
                          _update(index, item.copyWith(key: value)),
                    ),
                    _sectionGap,
                    TextFormField(
                      initialValue: item.value,
                      decoration: const InputDecoration(labelText: 'Value'),
                      onChanged: (value) =>
                          _update(index, item.copyWith(value: value)),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Checkbox(
                      value: item.enabled,
                      onChanged: (value) =>
                          _update(index, item.copyWith(enabled: value ?? true)),
                    ),
                    Text(
                      'Enabled',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        initialValue: item.key,
                        decoration: const InputDecoration(labelText: 'Key'),
                        onChanged: (value) =>
                            _update(index, item.copyWith(key: value)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        initialValue: item.value,
                        decoration: const InputDecoration(labelText: 'Value'),
                        onChanged: (value) =>
                            _update(index, item.copyWith(value: value)),
                      ),
                    ),
                    IconButton(
                      onPressed: () => _copyToClipboard(context, item),
                      tooltip: 'Copy to clipboard',
                      icon: const Icon(Icons.content_copy),
                    ),
                    if (showInlineDeleteAction)
                      IconButton(
                        onPressed: () => _deleteAt(index),
                        tooltip: 'Delete row',
                        icon: const Icon(Icons.delete_outline),
                      ),
                  ],
                ),
              if (showDescription) ...[
                _sectionGap,
                TextFormField(
                  initialValue: item.description,
                  decoration: const InputDecoration(labelText: 'Description'),
                  onChanged: (value) =>
                      _update(index, item.copyWith(description: value)),
                ),
              ],
              if (suggestedKeys.isNotEmpty) ...[
                _sectionGap,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final key in suggestedKeys.take(8))
                        ActionChip(
                          label: Text(key),
                          onPressed: () =>
                              _update(index, item.copyWith(key: key)),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _update(int index, KeyValueItem nextItem) {
    final next = [...items];
    next[index] = nextItem;
    onChanged(next);
  }

  void _deleteAt(int index) {
    final next = [...items]..removeAt(index);
    onChanged(next);
  }

  Future<void> _copyToClipboard(BuildContext context, KeyValueItem item) async {
    final key = item.key.trim();
    final value = item.value.trim();
    final text = key.isEmpty ? value : '$key: $value';
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Copied to clipboard')));
  }
}
