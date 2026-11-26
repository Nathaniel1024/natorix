import 'package:drift/drift.dart';

import '../database/app_database.dart';

class TemplateSeederService {
  const TemplateSeederService(this._database);

  final AppDatabase _database;

  Future<void> seedHttpBasics() async {
    await _ensureBaseEnvironment();

    final collectionId = await _database.into(_database.collections).insert(
          CollectionsCompanion.insert(
            name: 'HTTP Basics',
            description: const Value('Starter REST collection'),
            iconName: const Value('http'),
            colorHex: const Value(0xFF17C3B2),
          ),
        );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Fetch List (Query Params)',
      method: 'GET',
      url: '{{base_url}}/posts',
      query: '[{"id":"1","key":"userId","value":"1","enabled":true},{"id":"2","key":"_limit","value":"5","enabled":true}]',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Create Resource (JSON Body)',
      method: 'POST',
      url: '{{base_url}}/posts',
      headers: '[{"id":"1","key":"Content-Type","value":"application/json","enabled":true}]',
      bodyType: 'json',
      body: '{"title":"natorix","body":"mobile-first api client","userId":1}',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Replace Resource',
      method: 'PUT',
      url: '{{base_url}}/posts/1',
      headers: '[{"id":"1","key":"Content-Type","value":"application/json","enabled":true}]',
      bodyType: 'json',
      body: '{"id":1,"title":"updated","body":"full replacement","userId":1}',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Partial Update',
      method: 'PATCH',
      url: '{{base_url}}/posts/1',
      headers: '[{"id":"1","key":"Content-Type","value":"application/json","enabled":true}]',
      bodyType: 'json',
      body: '{"title":"patched title"}',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Remove Resource',
      method: 'DELETE',
      url: '{{base_url}}/posts/1',
    );
  }

  Future<void> seedGraphqlBasics() async {
    await _ensureBaseEnvironment();

    final collectionId = await _database.into(_database.collections).insert(
          CollectionsCompanion.insert(
            name: 'GraphQL Basics',
            description: const Value('Starter GraphQL collection'),
            iconName: const Value('graphql'),
            colorHex: const Value(0xFF343A5F),
          ),
        );

    const headers =
        '[{"id":"1","key":"Content-Type","value":"application/json","enabled":true}]';

    await _insertRequest(
      collectionId: collectionId,
      name: 'Query Without Variables',
      protocol: 'graphql',
      method: 'POST',
      url: 'https://countries.trevorblades.com/graphql',
      headers: headers,
      bodyType: 'graphql',
      body: 'query { continents { code name } }',
      graphqlVariablesJson: '{}',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Parameterized Query with Variables',
      protocol: 'graphql',
      method: 'POST',
      url: 'https://countries.trevorblades.com/graphql',
      headers: headers,
      bodyType: 'graphql',
      body:
          'query GetCountry(\$code: ID!) { country(code: \$code) { name capital currency emoji } }',
      graphqlVariablesJson: '{"code":"PH"}',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Schema Introspection Query',
      protocol: 'graphql',
      method: 'POST',
      url: 'https://countries.trevorblades.com/graphql',
      headers: headers,
      bodyType: 'graphql',
      body: 'query { __schema { queryType { name } types { name } } }',
      graphqlVariablesJson: '{}',
    );
  }

  Future<void> seedAuthPlayground() async {
    await _ensureBaseEnvironment();

    final collectionId = await _database.into(_database.collections).insert(
          CollectionsCompanion.insert(
            name: 'Auth & Headers Playground',
            iconName: const Value('key'),
            colorHex: const Value(0xFFDEC25C),
          ),
        );

    await _insertRequest(
      collectionId: collectionId,
      name: 'User-Agent / Headers Echo',
      method: 'GET',
      url: 'https://httpbin.org/headers',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Bearer Token Example',
      method: 'GET',
      url: 'https://httpbin.org/bearer',
      headers: '[{"id":"1","key":"Authorization","value":"Bearer {{token}}","enabled":true}]',
      authType: 'bearer',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Basic Auth Example',
      method: 'GET',
      url: 'https://httpbin.org/basic-auth/user/pass',
      authType: 'basic',
      authConfigJson: '{"username":"user","password":"pass"}',
    );
  }

  Future<void> seedFormAndMultipart() async {
    await _ensureBaseEnvironment();

    final collectionId = await _database.into(_database.collections).insert(
          CollectionsCompanion.insert(
            name: 'Form & Multipart Upload',
            iconName: const Value('upload_file'),
            colorHex: const Value(0xFF17C3B2),
          ),
        );

    await _insertRequest(
      collectionId: collectionId,
      name: 'URL Encoded Form',
      method: 'POST',
      url: 'https://httpbin.org/post',
      bodyType: 'xWwwFormUrlencoded',
      formFieldsJson:
          '[{"id":"1","key":"name","value":"Natorix","fieldType":"text","enabled":true}]',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Multipart Text + File',
      method: 'POST',
      url: 'https://httpbin.org/post',
      bodyType: 'formData',
      formFieldsJson:
          '[{"id":"1","key":"description","value":"test upload","fieldType":"text","enabled":true},{"id":"2","key":"file","value":"","filePath":"","fieldType":"file","enabled":true}]',
    );
  }

  Future<void> seedLocalhostDevServer() async {
    await _ensureBaseEnvironment();

    final collectionId = await _database.into(_database.collections).insert(
          CollectionsCompanion.insert(
            name: 'Localhost Dev Server',
            iconName: const Value('developer_mode'),
            colorHex: const Value(0xFF343A5F),
          ),
        );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Android Emulator API',
      method: 'GET',
      url: 'http://10.0.2.2:8000/api/health',
      headers: '[{"id":"1","key":"Accept","value":"application/json","enabled":true}]',
    );

    await _insertRequest(
      collectionId: collectionId,
      name: 'Localhost API',
      method: 'GET',
      url: 'http://localhost:8000/api/health',
      headers: '[{"id":"1","key":"Accept","value":"application/json","enabled":true}]',
    );
  }

  Future<void> seedBlankCustomCollection({
    required String name,
    required String iconName,
    required int colorHex,
  }) async {
    await _database.into(_database.collections).insert(
          CollectionsCompanion.insert(
            name: name,
            iconName: Value(iconName),
            colorHex: Value(colorHex),
          ),
        );
  }

  Future<void> _insertRequest({
    required int collectionId,
    required String name,
    required String method,
    required String url,
    String protocol = 'http',
    String headers = '[]',
    String query = '[]',
    String bodyType = 'none',
    String body = '',
    String? graphqlVariablesJson,
    String formFieldsJson = '[]',
    String authType = 'none',
    String authConfigJson = '{}',
  }) {
    return _database.into(_database.apiRequests).insert(
          ApiRequestsCompanion.insert(
            collectionId: Value(collectionId),
            name: name,
            protocol: Value(protocol),
            method: Value(method),
            url: url,
            headersJson: Value(headers),
            queryParamsJson: Value(query),
            bodyType: Value(bodyType),
            bodyContent: Value(body),
            graphqlVariablesJson: Value(graphqlVariablesJson),
            formFieldsJson: Value(formFieldsJson),
            authType: Value(authType),
            authConfigJson: Value(authConfigJson),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<void> _ensureBaseEnvironment() async {
    final environments = await _database.select(_database.environments).get();
    if (environments.isNotEmpty) return;

    await _database.into(_database.environments).insert(
          EnvironmentsCompanion.insert(
            name: 'Localhost',
            isActive: const Value(true),
            variablesJson: const Value(
              '[{"id":"base","key":"base_url","value":"https://jsonplaceholder.typicode.com","isSecret":false,"enabled":true},'
              '{"id":"token","key":"token","value":"replace-me","isSecret":true,"enabled":true}]',
            ),
          ),
        );
  }
}
