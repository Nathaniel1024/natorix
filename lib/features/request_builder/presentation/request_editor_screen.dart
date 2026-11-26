import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/key_value_item.dart';
import '../../../core/network/curl_service.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/key_value_crud_editor.dart';
import '../../response_inspector/presentation/response_viewer.dart';
import '../application/request_draft.dart';
import '../application/request_execution_controller.dart';

enum _MobilePane { request, response }

class RequestEditorScreen extends ConsumerStatefulWidget {
  const RequestEditorScreen({super.key});

  @override
  ConsumerState<RequestEditorScreen> createState() => _RequestEditorScreenState();
}

class _RequestEditorScreenState extends ConsumerState<RequestEditorScreen> {
  late final TextEditingController _urlController;
  final TextEditingController _curlController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  final TextEditingController _graphqlVarsController = TextEditingController(text: '{}');

  bool _updatingUrl = false;
  _MobilePane _mobilePane = _MobilePane.request;

  static const _methods = ['GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'HEAD', 'OPTIONS', 'PURGE', 'PROPFIND'];
  static const _bodyTypes = ['none', 'json', 'graphql', 'formData', 'xWwwFormUrlencoded', 'raw'];
  static const _rawTypes = ['text', 'xml', 'html', 'javascript'];
  static const _authTypes = ['none', 'bearer', 'basic', 'apiKey', 'customHeader'];
  static const _headerSuggestions = [
    'Authorization',
    'Content-Type',
    'Accept',
    'Cache-Control',
    'User-Agent',
    'X-Requested-With',
  ];

  @override
  void initState() {
    super.initState();
    final draft = ref.read(requestExecutionControllerProvider).draft;
    _urlController = TextEditingController(text: draft.url);
    _bodyController.text = draft.bodyContent;
    _graphqlVarsController.text = draft.graphqlVariablesJson;
  }

  @override
  void dispose() {
    _urlController.dispose();
    _curlController.dispose();
    _bodyController.dispose();
    _graphqlVarsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(requestExecutionControllerProvider);
    final controller = ref.read(requestExecutionControllerProvider.notifier);
    final draft = state.draft;
    final settings = ref.watch(themeSettingsProvider);

    ref.listen<RequestExecutionState>(requestExecutionControllerProvider, (previous, next) {
      if (previous?.running == true && !next.running && next.result != null && mounted) {
        setState(() => _mobilePane = _MobilePane.response);
      }
    });

    _syncControllers(draft);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 720;

        if (isMobile) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: _buildControls(draft, state, controller, mobile: true),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: _buildMobileSegmentedBar(state),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: _mobilePane == _MobilePane.request
                        ? _buildTabbedEditors(draft, controller)
                        : ResponseViewer(
                            result: state.result,
                            state: state.mood,
                            showMascotAnimation: settings.mascotAnimations,
                            error: state.error,
                          ),
                  ),
                ),
              ),
              _buildPinnedQuickInsertBar(draft, controller),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 6,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    _buildControls(draft, state, controller, mobile: false),
                    const SizedBox(height: 8),
                    Expanded(child: _buildTabbedEditors(draft, controller)),
                    _buildPinnedQuickInsertBar(draft, controller),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 12, 12, 12),
                child: ResponseViewer(
                  result: state.result,
                  state: state.mood,
                  showMascotAnimation: settings.mascotAnimations,
                  error: state.error,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _syncControllers(RequestDraft draft) {
    if (!_updatingUrl && _urlController.text != draft.url) {
      _urlController.text = draft.url;
      _urlController.selection = TextSelection.collapsed(offset: _urlController.text.length);
    }

    if (_bodyController.text != draft.bodyContent) {
      _bodyController.text = draft.bodyContent;
      _bodyController.selection = TextSelection.collapsed(offset: _bodyController.text.length);
    }

    if (_graphqlVarsController.text != draft.graphqlVariablesJson) {
      _graphqlVarsController.text = draft.graphqlVariablesJson;
      _graphqlVarsController.selection = TextSelection.collapsed(offset: _graphqlVarsController.text.length);
    }
  }

  Widget _buildControls(
    RequestDraft draft,
    RequestExecutionState state,
    RequestExecutionController controller, {
    required bool mobile,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 132,
                  child: DropdownButtonFormField<String>(
                    initialValue: draft.protocol,
                    isExpanded: false,
                    decoration: const InputDecoration(
                      labelText: 'Protocol',
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'http', child: Text('HTTP')),
                      DropdownMenuItem(value: 'graphql', child: Text('GQL')),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      final next = draft.copyWith(
                        protocol: value,
                        method: value == 'graphql' ? 'POST' : draft.method,
                        bodyType: value == 'graphql' ? 'graphql' : draft.bodyType,
                        headers: value == 'graphql'
                            ? _ensureHeader([...draft.headers], 'Content-Type', 'application/json')
                            : draft.headers,
                      );
                      controller.updateDraft(next);
                    },
                  ),
                ),
                SizedBox(
                  width: 132,
                  child: DropdownButtonFormField<String>(
                    initialValue: draft.method,
                    isExpanded: false,
                    decoration: const InputDecoration(
                      labelText: 'Method',
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    ),
                    items: _methods
                        .map((method) => DropdownMenuItem(value: method, child: Text(method)))
                        .toList(),
                    onChanged: draft.protocol == 'graphql'
                        ? null
                        : (value) {
                            if (value == null) return;
                            controller.updateDraft(draft.copyWith(method: value));
                          },
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'cURL actions',
                  onSelected: (value) async {
                    if (value == 'import') {
                      await _showCurlImportDialog(draft, controller);
                    } else if (value == 'export') {
                      await _showCurlExportDialog(draft);
                    }
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'import', child: Text('Import cURL')),
                    PopupMenuItem(value: 'export', child: Text('Export cURL')),
                  ],
                  child: const Chip(
                    avatar: Icon(Icons.more_horiz, size: 18),
                    label: Text('cURL'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _urlController,
                    decoration: const InputDecoration(labelText: 'URL'),
                    onChanged: (value) {
                      final parsed = Uri.tryParse(value);
                      final query = parsed == null
                          ? draft.queryParams
                          : parsed.queryParameters.entries
                              .map((entry) => KeyValueItem(key: entry.key, value: entry.value))
                              .toList();
                      controller.updateDraft(draft.copyWith(url: value, queryParams: query));
                    },
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: state.running ? null : controller.run,
                  icon: state.running
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                  label: Text(mobile ? 'Send' : 'Send Request'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileSegmentedBar(RequestExecutionState state) {
    final hasResponse = state.result != null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: SegmentedButton<_MobilePane>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: _MobilePane.request, label: Text('Request')),
                  ButtonSegment(value: _MobilePane.response, label: Text('Response')),
                ],
                selected: {_mobilePane},
                onSelectionChanged: (selection) {
                  setState(() => _mobilePane = selection.first);
                },
              ),
            ),
            const SizedBox(width: 8),
            if (hasResponse)
              Chip(
                label: Text('${state.result!.statusCode ?? '--'}'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabbedEditors(RequestDraft draft, RequestExecutionController controller) {
    return Card(
      child: DefaultTabController(
        length: 4,
        child: Column(
          children: [
            TabBar(
              isScrollable: true,
              tabs: [
                Tab(text: 'Params (${draft.queryParams.length})'),
                Tab(text: 'Headers (${draft.headers.length})'),
                const Tab(text: 'Auth'),
                const Tab(text: 'Body'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildScrollableTab(
                    KeyValueCrudEditor(
                      items: draft.queryParams,
                      stackKeyValueFields: true,
                      onChanged: (items) {
                        final nextUrl = _urlWithParams(draft.url, items);
                        _updatingUrl = true;
                        _urlController.text = nextUrl;
                        _updatingUrl = false;
                        controller.updateDraft(draft.copyWith(queryParams: items, url: nextUrl));
                      },
                    ),
                  ),
                  _buildScrollableTab(
                    KeyValueCrudEditor(
                      items: draft.headers,
                      showDescription: true,
                      stackKeyValueFields: true,
                      showInlineDeleteAction: true,
                      suggestedKeys: _headerSuggestions,
                      onChanged: (items) => controller.updateDraft(draft.copyWith(headers: items)),
                    ),
                  ),
                  _buildScrollableTab(
                    Column(
                      children: [
                        DropdownButtonFormField<String>(
                          initialValue: draft.authType,
                          isExpanded: true,
                          decoration: const InputDecoration(labelText: 'Auth Type'),
                          items: _authTypes
                              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                              .toList(),
                          onChanged: (value) {
                            if (value == null) return;
                            controller.updateDraft(draft.copyWith(authType: value));
                          },
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          initialValue: draft.authConfigJson,
                          minLines: 4,
                          maxLines: 8,
                          decoration: const InputDecoration(labelText: 'Auth Config JSON'),
                          onChanged: (value) => controller.updateDraft(draft.copyWith(authConfigJson: value)),
                        ),
                      ],
                    ),
                  ),
                  _buildBodyTab(draft, controller),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBodyTab(RequestDraft draft, RequestExecutionController controller) {
    return _buildScrollableTab(
      Column(
        children: [
          DropdownButtonFormField<String>(
            initialValue: draft.bodyType,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Body Type'),
            items: _bodyTypes
                .map((value) => DropdownMenuItem(value: value, child: Text(value)))
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              var nextHeaders = [...draft.headers];
              if (value == 'json') {
                nextHeaders = _ensureHeader(nextHeaders, 'Content-Type', 'application/json');
              }
              if (value == 'raw') {
                nextHeaders = _ensureHeader(nextHeaders, 'Content-Type', _rawContentType(draft.rawSubType));
              }
              controller.updateDraft(draft.copyWith(bodyType: value, headers: nextHeaders));
            },
          ),
          const SizedBox(height: 8),
          if (draft.bodyType == 'graphql') ...[
            TextFormField(
              controller: _bodyController,
              minLines: 6,
              maxLines: 10,
              decoration: const InputDecoration(labelText: 'Query / Mutation'),
              onChanged: (value) => controller.updateDraft(draft.copyWith(bodyContent: value)),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _graphqlVarsController,
              minLines: 4,
              maxLines: 8,
              decoration: const InputDecoration(labelText: 'Variables JSON'),
              onChanged: (value) => controller.updateDraft(draft.copyWith(graphqlVariablesJson: value)),
            ),
          ] else if (draft.bodyType == 'formData' || draft.bodyType == 'xWwwFormUrlencoded') ...[
            _FormDataEditor(
              items: draft.formFields,
              onChanged: (items) => controller.updateDraft(draft.copyWith(formFields: items)),
            ),
          ] else if (draft.bodyType == 'raw') ...[
            DropdownButtonFormField<String>(
              initialValue: draft.rawSubType,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Raw Format'),
              items: _rawTypes
                  .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
              onChanged: (type) {
                if (type == null) return;
                final headers = _ensureHeader([...draft.headers], 'Content-Type', _rawContentType(type));
                controller.updateDraft(draft.copyWith(rawSubType: type, headers: headers));
              },
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _bodyController,
              minLines: 6,
              maxLines: 10,
              decoration: const InputDecoration(labelText: 'Raw Body'),
              onChanged: (value) => controller.updateDraft(draft.copyWith(bodyContent: value)),
            ),
          ] else if (draft.bodyType == 'json') ...[
            Row(
              children: [
                FilledButton.tonalIcon(
                  onPressed: () {
                    try {
                      final pretty = const JsonEncoder.withIndent('  ').convert(jsonDecode(_bodyController.text));
                      _bodyController.text = pretty;
                      controller.updateDraft(draft.copyWith(bodyContent: pretty));
                    } catch (_) {}
                  },
                  icon: const Icon(Icons.auto_fix_high),
                  label: const Text('Prettify JSON'),
                ),
                const SizedBox(width: 8),
                Expanded(child: _JsonValidityBadge(input: _bodyController.text)),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _bodyController,
              minLines: 6,
              maxLines: 10,
              decoration: const InputDecoration(labelText: 'JSON Body'),
              onChanged: (value) => controller.updateDraft(draft.copyWith(bodyContent: value)),
            ),
          ] else ...[
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('No body for this request.'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildScrollableTab(Widget child) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: SingleChildScrollView(child: child),
    );
  }

  Widget _buildPinnedQuickInsertBar(RequestDraft draft, RequestExecutionController controller) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 160),
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
        child: _QuickInsertBar(
          graphql: draft.protocol == 'graphql' || draft.bodyType == 'graphql',
          onTap: (snippet) {
            final current = _bodyController.text;
            final next = '$current$snippet';
            _bodyController.text = next;
            controller.updateDraft(draft.copyWith(bodyContent: next));
          },
        ),
      ),
    );
  }

  Future<void> _showCurlImportDialog(RequestDraft draft, RequestExecutionController controller) async {
    _curlController.clear();

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Import cURL'),
        content: TextField(
          controller: _curlController,
          minLines: 6,
          maxLines: 12,
          decoration: const InputDecoration(hintText: 'Paste cURL command'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final service = CurlService();
              final result = service.parse(_curlController.text);
              controller.updateDraft(
                draft.copyWith(
                  method: result.method,
                  url: result.url,
                  headers: result.headers,
                  bodyContent: result.body,
                ),
              );
              Navigator.pop(context);
            },
            child: const Text('Import'),
          ),
        ],
      ),
    );
  }

  Future<void> _showCurlExportDialog(RequestDraft draft) async {
    final service = CurlService();
    final export = service.export(
      method: draft.method,
      url: draft.url,
      headers: draft.headers,
      body: draft.bodyContent,
    );

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export cURL'),
        content: SelectableText(export, style: const TextStyle(fontFamily: 'monospace')),
        actions: [
          TextButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: export));
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Copy'),
          ),
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  List<KeyValueItem> _ensureHeader(List<KeyValueItem> headers, String key, String value) {
    final index = headers.indexWhere((item) => item.key.toLowerCase() == key.toLowerCase());
    if (index < 0) {
      headers.add(KeyValueItem(key: key, value: value));
      return headers;
    }

    headers[index] = headers[index].copyWith(value: value, enabled: true);
    return headers;
  }

  String _rawContentType(String rawSubType) {
    return switch (rawSubType) {
      'xml' => 'application/xml',
      'html' => 'text/html',
      'javascript' => 'application/javascript',
      _ => 'text/plain',
    };
  }

  String _urlWithParams(String rawUrl, List<KeyValueItem> params) {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return rawUrl;
    final nextQuery = <String, String>{
      for (final p in params)
        if (p.enabled && p.key.trim().isNotEmpty) p.key.trim(): p.value,
    };
    return uri.replace(queryParameters: nextQuery.isEmpty ? null : nextQuery).toString();
  }
}

class _JsonValidityBadge extends StatelessWidget {
  const _JsonValidityBadge({required this.input});

  final String input;

  @override
  Widget build(BuildContext context) {
    bool valid;
    try {
      if (input.trim().isEmpty) {
        valid = true;
      } else {
        jsonDecode(input);
        valid = true;
      }
    } catch (_) {
      valid = false;
    }

    return Chip(
      avatar: Icon(valid ? Icons.check_circle : Icons.error, size: 16),
      label: Text(valid ? 'Valid JSON' : 'Invalid JSON'),
    );
  }
}

class _QuickInsertBar extends StatelessWidget {
  const _QuickInsertBar({required this.graphql, required this.onTap});

  final bool graphql;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    final snippets = graphql
        ? ['query ', 'mutation ', r'$', '...on ', '{', '}']
        : ['{{', '}}', '{', '}', '"', ':', 'Bearer ', 'application/json'];

    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: snippets.length,
        itemBuilder: (context, index) => ActionChip(
          label: Text(snippets[index]),
          onPressed: () => onTap(snippets[index]),
        ),
        separatorBuilder: (context, index) => const SizedBox(width: 6),
      ),
    );
  }
}

class _FormDataEditor extends StatelessWidget {
  const _FormDataEditor({required this.items, required this.onChanged});

  final List<FormFieldItem> items;
  final ValueChanged<List<FormFieldItem>> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int index = 0; index < items.length; index++)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: items[index].enabled,
                        onChanged: (v) {
                          final next = [...items];
                          next[index] = items[index].copyWith(enabled: v ?? true);
                          onChanged(next);
                        },
                      ),
                      Expanded(
                        child: TextFormField(
                          initialValue: items[index].key,
                          decoration: const InputDecoration(labelText: 'Key'),
                          onChanged: (value) {
                            final next = [...items];
                            next[index] = items[index].copyWith(key: value);
                            onChanged(next);
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<FormFieldType>(
                          initialValue: items[index].fieldType,
                          decoration: const InputDecoration(labelText: 'Type'),
                          isExpanded: true,
                          items: const [
                            DropdownMenuItem(value: FormFieldType.text, child: Text('Text')),
                            DropdownMenuItem(value: FormFieldType.file, child: Text('File')),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            final next = [...items];
                            next[index] = items[index].copyWith(fieldType: value);
                            onChanged(next);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (items[index].fieldType == FormFieldType.file)
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            items[index].filePath?.isNotEmpty == true
                                ? items[index].filePath!
                                : 'No file selected',
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            final files = await FilePicker.pickFiles();
                            if (files.isEmpty || files.first.path == null) return;
                            final path = files.first.path!;
                            final next = [...items];
                            next[index] = items[index].copyWith(filePath: path);
                            onChanged(next);
                          },
                          child: const Text('Pick File'),
                        ),
                      ],
                    )
                  else
                    TextFormField(
                      initialValue: items[index].value,
                      decoration: const InputDecoration(labelText: 'Value'),
                      onChanged: (value) {
                        final next = [...items];
                        next[index] = items[index].copyWith(value: value);
                        onChanged(next);
                      },
                    ),
                ],
              ),
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => onChanged([...items, FormFieldItem()]),
            icon: const Icon(Icons.add),
            label: const Text('Add Field'),
          ),
        ),
      ],
    );
  }
}
