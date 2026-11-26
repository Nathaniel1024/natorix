import '../../../core/models/key_value_item.dart';

class RequestDraft {
  const RequestDraft({
    required this.protocol,
    required this.method,
    required this.url,
    required this.bodyType,
    required this.rawSubType,
    required this.bodyContent,
    required this.graphqlVariablesJson,
    required this.headers,
    required this.queryParams,
    required this.formFields,
    required this.authType,
    required this.authConfigJson,
  });

  factory RequestDraft.defaults() => const RequestDraft(
        protocol: 'http',
        method: 'GET',
        url: 'https://jsonplaceholder.typicode.com/posts',
        bodyType: 'none',
        rawSubType: 'text',
        bodyContent: '',
        graphqlVariablesJson: '{}',
        headers: <KeyValueItem>[],
        queryParams: <KeyValueItem>[],
        formFields: <FormFieldItem>[],
        authType: 'none',
        authConfigJson: '{}',
      );

  final String protocol;
  final String method;
  final String url;
  final String bodyType;
  final String rawSubType;
  final String bodyContent;
  final String graphqlVariablesJson;
  final List<KeyValueItem> headers;
  final List<KeyValueItem> queryParams;
  final List<FormFieldItem> formFields;
  final String authType;
  final String authConfigJson;

  RequestDraft copyWith({
    String? protocol,
    String? method,
    String? url,
    String? bodyType,
    String? rawSubType,
    String? bodyContent,
    String? graphqlVariablesJson,
    List<KeyValueItem>? headers,
    List<KeyValueItem>? queryParams,
    List<FormFieldItem>? formFields,
    String? authType,
    String? authConfigJson,
  }) {
    return RequestDraft(
      protocol: protocol ?? this.protocol,
      method: method ?? this.method,
      url: url ?? this.url,
      bodyType: bodyType ?? this.bodyType,
      rawSubType: rawSubType ?? this.rawSubType,
      bodyContent: bodyContent ?? this.bodyContent,
      graphqlVariablesJson: graphqlVariablesJson ?? this.graphqlVariablesJson,
      headers: headers ?? this.headers,
      queryParams: queryParams ?? this.queryParams,
      formFields: formFields ?? this.formFields,
      authType: authType ?? this.authType,
      authConfigJson: authConfigJson ?? this.authConfigJson,
    );
  }
}
