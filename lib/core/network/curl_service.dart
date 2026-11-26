import '../models/key_value_item.dart';

class CurlImportResult {
  const CurlImportResult({
    required this.method,
    required this.url,
    required this.headers,
    required this.body,
  });

  final String method;
  final String url;
  final List<KeyValueItem> headers;
  final String body;
}

class CurlService {
  CurlImportResult parse(String input) {
    final methodMatch = RegExp(r'-X\s+([A-Z]+)').firstMatch(input);
    final urlMatch = RegExp("'((?:https?:\\/\\/)[^']+)'|\"((?:https?:\\/\\/)[^\"]+)\"")
        .firstMatch(input);
    final headerMatches = RegExp(r"-H\s+'([^:]+):\s*([^']*)'").allMatches(input);
    final dataMatch = RegExp(r"--data(?:-raw)?\s+'([\s\S]+?)'").firstMatch(input);

    return CurlImportResult(
      method: methodMatch?.group(1) ?? 'GET',
      url: urlMatch?.group(1) ?? urlMatch?.group(2) ?? '',
      headers: headerMatches
          .map((m) => KeyValueItem(key: m.group(1) ?? '', value: m.group(2) ?? ''))
          .toList(),
      body: dataMatch?.group(1) ?? '',
    );
  }

  String export({
    required String method,
    required String url,
    required List<KeyValueItem> headers,
    required String body,
  }) {
    final buffer = StringBuffer('curl -X $method');
    for (final header in headers.where((h) => h.enabled && h.key.isNotEmpty)) {
      buffer.write(" -H '${header.key}: ${header.value}'");
    }
    if (body.trim().isNotEmpty) {
      buffer.write(" --data-raw '${body.replaceAll("'", "\\'")}'");
    }
    buffer.write(" '$url'");
    return buffer.toString();
  }
}
