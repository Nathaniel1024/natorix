import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import '../models/key_value_item.dart';
import '../theme/theme_settings.dart';
import 'interpolation_engine.dart';

enum RequestMoodState { idle, loading, success, clientError, serverError }

class NetworkExecutionResult {
  const NetworkExecutionResult({
    required this.statusCode,
    required this.statusText,
    required this.latencyMs,
    required this.responseSizeBytes,
    required this.responseHeaders,
    required this.requestHeaders,
    required this.responseBody,
    required this.resolvedUrl,
    required this.mood,
    required this.requestSentBody,
  });

  final int? statusCode;
  final String statusText;
  final int latencyMs;
  final int responseSizeBytes;
  final Map<String, List<String>> responseHeaders;
  final Map<String, dynamic> requestHeaders;
  final String responseBody;
  final String resolvedUrl;
  final RequestMoodState mood;
  final String requestSentBody;
}

class HttpClientService {
  HttpClientService(this._interpolationEngine);

  final InterpolationEngine _interpolationEngine;

  Future<NetworkExecutionResult> execute({
    required String protocol,
    required String method,
    required String url,
    required String bodyType,
    required String bodyContent,
    required String? graphqlVariablesJson,
    required List<KeyValueItem> headers,
    required List<KeyValueItem> queryParams,
    required List<FormFieldItem> formFields,
    required List<EnvVariable> environmentVariables,
    required ThemeSettings settings,
  }) async {
    final String resolvedUrl = _interpolationEngine.resolve(url, environmentVariables);
    final Dio dio = Dio(
      BaseOptions(
        connectTimeout: Duration(seconds: settings.defaultTimeoutSeconds),
        receiveTimeout: Duration(seconds: settings.defaultTimeoutSeconds),
        sendTimeout: Duration(seconds: settings.defaultTimeoutSeconds),
        followRedirects: settings.followRedirects,
        validateStatus: (_) => true,
        headers: <String, String>{'User-Agent': settings.defaultUserAgent},
      ),
    );

    if (!settings.verifySsl) {
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient();
        client.badCertificateCallback = (certificate, host, port) => true;
        return client;
      };
    }

    final Map<String, String> resolvedHeaders =
        _interpolationEngine.resolveHeaders(headers, environmentVariables);

    final Map<String, dynamic> queryMap = <String, dynamic>{
      for (final param in queryParams)
        if (param.enabled && param.key.trim().isNotEmpty)
          _interpolationEngine.resolve(param.key.trim(), environmentVariables):
              _interpolationEngine.resolve(param.value, environmentVariables),
    };

    final Stopwatch stopwatch = Stopwatch()..start();

    dynamic data;
    String requestSentBody = '';

    if (protocol == 'graphql' || bodyType == 'graphql') {
      final variables = (graphqlVariablesJson?.trim().isNotEmpty ?? false)
          ? jsonDecode(_interpolationEngine.resolve(graphqlVariablesJson!, environmentVariables))
          : <String, dynamic>{};
      data = <String, dynamic>{
        'query': _interpolationEngine.resolve(bodyContent, environmentVariables),
        'variables': variables,
      };
      resolvedHeaders['Content-Type'] = 'application/json';
      requestSentBody = const JsonEncoder.withIndent('  ').convert(data);
    } else if (bodyType == 'json') {
      data = _interpolationEngine.resolve(bodyContent, environmentVariables);
      resolvedHeaders['Content-Type'] = 'application/json';
      requestSentBody = data.toString();
    } else if (bodyType == 'xWwwFormUrlencoded') {
      data = <String, dynamic>{
        for (final item in formFields)
          if (item.enabled && item.fieldType == FormFieldType.text)
            _interpolationEngine.resolve(item.key, environmentVariables):
                _interpolationEngine.resolve(item.value, environmentVariables),
      };
      resolvedHeaders['Content-Type'] = 'application/x-www-form-urlencoded';
      requestSentBody = data.toString();
    } else if (bodyType == 'formData') {
      data = FormData();
      final formData = data as FormData;
      for (final field in formFields.where((f) => f.enabled)) {
        if (field.fieldType == FormFieldType.file && field.filePath != null) {
          formData.files.add(
            MapEntry(
              field.key,
              await MultipartFile.fromFile(field.filePath!, filename: field.filePath!.split('/').last),
            ),
          );
        } else {
          formData.fields.add(
            MapEntry(
              _interpolationEngine.resolve(field.key, environmentVariables),
              _interpolationEngine.resolve(field.value, environmentVariables),
            ),
          );
        }
      }
      requestSentBody = 'multipart/form-data (${formData.fields.length} fields, ${formData.files.length} files)';
    } else if (bodyType == 'raw') {
      data = _interpolationEngine.resolve(bodyContent, environmentVariables);
      requestSentBody = data.toString();
    }

    final response = await dio.request<dynamic>(
      resolvedUrl,
      data: data,
      queryParameters: queryMap,
      options: Options(method: protocol == 'graphql' ? 'POST' : method, headers: resolvedHeaders),
    );

    stopwatch.stop();

    final dynamic responsePayload = response.data;
    final String responseBody = responsePayload is String
        ? responsePayload
        : const JsonEncoder.withIndent('  ').convert(responsePayload);

    final bool hasGraphQlErrors =
        responsePayload is Map<String, dynamic> && responsePayload['errors'] is List;

    final RequestMoodState mood;
    final int? status = response.statusCode;
    if (status == null) {
      mood = RequestMoodState.serverError;
    } else if (status >= 500) {
      mood = RequestMoodState.serverError;
    } else if (status >= 400 || hasGraphQlErrors) {
      mood = RequestMoodState.clientError;
    } else {
      mood = RequestMoodState.success;
    }

    return NetworkExecutionResult(
      statusCode: status,
      statusText: response.statusMessage ?? '',
      latencyMs: stopwatch.elapsedMilliseconds,
      responseSizeBytes: utf8.encode(responseBody).length,
      responseHeaders: response.headers.map,
      requestHeaders: resolvedHeaders,
      responseBody: responseBody,
      resolvedUrl: response.realUri.toString(),
      mood: mood,
      requestSentBody: requestSentBody,
    );
  }
}
