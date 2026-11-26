import 'dart:convert';

import 'package:drift/drift.dart' as drift;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/models/key_value_item.dart';
import '../../../core/network/http_client_service.dart';
import '../../../core/network/interpolation_engine.dart';
import '../../../core/theme/theme_controller.dart';
import 'request_draft.dart';

class RequestExecutionState {
  const RequestExecutionState({
    required this.draft,
    required this.mood,
    this.result,
    this.running = false,
    this.error,
  });

  factory RequestExecutionState.initial() => RequestExecutionState(
    draft: RequestDraft.defaults(),
    mood: RequestMoodState.idle,
  );

  final RequestDraft draft;
  final RequestMoodState mood;
  final NetworkExecutionResult? result;
  final bool running;
  final String? error;

  RequestExecutionState copyWith({
    RequestDraft? draft,
    RequestMoodState? mood,
    NetworkExecutionResult? result,
    bool? running,
    String? error,
  }) {
    return RequestExecutionState(
      draft: draft ?? this.draft,
      mood: mood ?? this.mood,
      result: result ?? this.result,
      running: running ?? this.running,
      error: error,
    );
  }
}

final requestExecutionControllerProvider =
    NotifierProvider<RequestExecutionController, RequestExecutionState>(
      RequestExecutionController.new,
    );

class RequestExecutionController extends Notifier<RequestExecutionState> {
  late final HttpClientService _client;

  @override
  RequestExecutionState build() {
    _client = HttpClientService(InterpolationEngine());
    return RequestExecutionState.initial();
  }

  void updateDraft(RequestDraft draft) {
    state = state.copyWith(
      draft: draft,
      mood: RequestMoodState.idle,
      error: null,
    );
  }

  void restoreFromHistory({
    required RequestDraft draft,
    required RequestHistoryData history,
  }) {
    final responseHeaders = _decodeResponseHeaders(history.responseHeadersJson);
    final requestHeaders = _decodeRequestHeaders(history.requestHeadersJson);

    final result = NetworkExecutionResult(
      statusCode: history.statusCode,
      statusText: '',
      latencyMs: history.latencyMs,
      responseSizeBytes: history.responseSizeBytes,
      responseHeaders: responseHeaders,
      requestHeaders: requestHeaders,
      responseBody: history.responseBody,
      resolvedUrl: history.url,
      mood: _moodFromStatus(history.statusCode),
      requestSentBody: history.requestBody,
    );

    state = state.copyWith(
      draft: draft,
      result: result,
      running: false,
      mood: result.mood,
      error: null,
    );
  }

  Future<void> run() async {
    final settings = ref.read(themeSettingsProvider);
    final db = ref.read(databaseProvider);
    state = state.copyWith(
      running: true,
      mood: RequestMoodState.loading,
      error: null,
    );

    try {
      final environments = await db.select(db.environments).get();
      final active = environments.where((e) => e.isActive).toList();
      final vars = active.isEmpty
          ? <EnvVariable>[]
          : EnvVariable.decodeList(active.first.variablesJson);

      final result = await _client.execute(
        protocol: state.draft.protocol,
        method: state.draft.method,
        url: state.draft.url,
        bodyType: state.draft.bodyType,
        bodyContent: state.draft.bodyContent,
        graphqlVariablesJson: state.draft.graphqlVariablesJson,
        headers: state.draft.headers,
        queryParams: state.draft.queryParams,
        formFields: state.draft.formFields,
        environmentVariables: vars,
        settings: settings,
      );

      await db.addHistory(
        RequestHistoryCompanion.insert(
          protocol: state.draft.protocol,
          method: state.draft.method,
          url: result.resolvedUrl,
          bodyType: drift.Value(state.draft.bodyType),
          requestBody: drift.Value(state.draft.bodyContent),
          statusCode: drift.Value(result.statusCode),
          latencyMs: result.latencyMs,
          responseSizeBytes: result.responseSizeBytes,
          requestHeadersJson: jsonEncode(result.requestHeaders),
          responseHeadersJson: jsonEncode(result.responseHeaders),
          responseBody: result.responseBody,
        ),
      );

      state = state.copyWith(result: result, running: false, mood: result.mood);
    } catch (error) {
      state = state.copyWith(
        running: false,
        mood: RequestMoodState.serverError,
        error: error.toString(),
      );
    }
  }

  RequestMoodState _moodFromStatus(int? statusCode) {
    if (statusCode == null) return RequestMoodState.serverError;
    if (statusCode >= 500) return RequestMoodState.serverError;
    if (statusCode >= 400) return RequestMoodState.clientError;
    return RequestMoodState.success;
  }

  Map<String, dynamic> _decodeRequestHeaders(String source) {
    try {
      final decoded = jsonDecode(source);
      if (decoded is! Map) return const <String, dynamic>{};
      return Map<String, dynamic>.from(decoded);
    } catch (_) {
      return const <String, dynamic>{};
    }
  }

  Map<String, List<String>> _decodeResponseHeaders(String source) {
    try {
      final decoded = jsonDecode(source);
      if (decoded is! Map) return const <String, List<String>>{};
      return decoded.map<String, List<String>>((key, value) {
        if (value is List) {
          return MapEntry(
            key.toString(),
            value.map((item) => item.toString()).toList(growable: false),
          );
        }
        if (value == null) {
          return MapEntry(key.toString(), const <String>[]);
        }
        return MapEntry(key.toString(), <String>[value.toString()]);
      });
    } catch (_) {
      return const <String, List<String>>{};
    }
  }
}
