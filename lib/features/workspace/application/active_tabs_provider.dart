import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/models/key_value_item.dart';
import '../../request_builder/application/request_draft.dart';
import '../../request_builder/application/request_execution_controller.dart';
import 'request_tab_controller.dart';

final workspacePageIndexProvider =
    NotifierProvider<WorkspacePageIndexController, int>(
      WorkspacePageIndexController.new,
    );

class WorkspacePageIndexController extends Notifier<int> {
  @override
  int build() => 0;

  void setPage(int value) => state = value;
}

final activeTabsProvider = Provider<ActiveTabsController>(
  ActiveTabsController.new,
);

class ActiveTabsController {
  const ActiveTabsController(this._ref);

  final Ref _ref;

  void openHistoryInNewTab(RequestHistoryData entry) {
    final tabController = _ref.read(requestTabControllerProvider.notifier);
    final requestController = _ref.read(
      requestExecutionControllerProvider.notifier,
    );

    final tabTitle = _tabTitleFor(entry);
    tabController.addTab(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: tabTitle,
    );

    final draft = RequestDraft(
      protocol: entry.protocol,
      method: entry.method,
      url: entry.url,
      bodyType: entry.bodyType,
      rawSubType: 'text',
      bodyContent: entry.requestBody,
      graphqlVariablesJson: '{}',
      headers: _decodeHeaders(entry.requestHeadersJson),
      queryParams: const <KeyValueItem>[],
      formFields: const <FormFieldItem>[],
      authType: 'none',
      authConfigJson: '{}',
    );

    requestController.restoreFromHistory(draft: draft, history: entry);
    _ref.read(workspacePageIndexProvider.notifier).setPage(0);
  }

  String _tabTitleFor(RequestHistoryData entry) {
    final uri = Uri.tryParse(entry.url);
    final path = uri?.path.trim();
    if (path != null && path.isNotEmpty && path != '/') {
      return '${entry.method} $path';
    }
    return entry.method;
  }

  List<KeyValueItem> _decodeHeaders(String source) {
    try {
      final decoded = jsonDecode(source);
      if (decoded is! Map) return const <KeyValueItem>[];

      return decoded.entries
          .map((entry) {
            final value = entry.value;
            final headerValue = switch (value) {
              List values => values.join(', '),
              null => '',
              _ => value.toString(),
            };
            return KeyValueItem(key: entry.key.toString(), value: headerValue);
          })
          .toList(growable: false);
    } catch (_) {
      return const <KeyValueItem>[];
    }
  }
}
