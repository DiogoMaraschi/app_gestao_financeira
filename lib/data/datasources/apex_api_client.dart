import 'dart:convert';

import 'package:http/http.dart' as http;

class ApexApiClient {
  ApexApiClient({
    required this.clientId,
    required this.clientSecret,
    http.Client? client,
  }) : _client = client ?? http.Client();

  static final Uri _tokenUri = Uri.parse(
    'https://oracleapex.com/ords/projeto_integrador/oauth/token',
  );

  final String clientId;
  final String clientSecret;
  final http.Client _client;
  String? _accessToken;
  DateTime? _expiresAt;

  Future<dynamic> get(Uri uri) async {
    final response = await _client.get(uri, headers: await _headers());
    return _decodeResponse(response);
  }

  Future<dynamic> post(Uri uri, Map<String, Object?> data) async {
    final response = await _client.post(
      uri,
      headers: await _headers(),
      body: jsonEncode(data),
    );
    return _decodeResponse(response);
  }

  Future<dynamic> put(Uri uri, Map<String, Object?> data) async {
    final response = await _client.put(
      uri,
      headers: await _headers(),
      body: jsonEncode(data),
    );
    final body = _decodeResponse(response);
    if (body is Map) {
      Object? rawStatus;
      for (final entry in body.entries) {
        if (entry.key.toString().toLowerCase() == 'status') {
          rawStatus = entry.value;
          break;
        }
      }
      final status = rawStatus?.toString();
      if (status != null && status.toLowerCase() != 'sucesso_atualizacao') {
        final message = body.entries
            .where(
              (entry) => [
                'mensagem_real',
                'message',
                'detail',
              ].contains(entry.key.toString().toLowerCase()),
            )
            .map((entry) => entry.value?.toString())
            .firstWhere(
              (value) => value != null && value.isNotEmpty,
              orElse: () => status,
            );
        throw ApexApiException(message ?? status);
      }
    }
    return body;
  }

  Future<void> delete(Uri uri) async {
    final headers = await _headers();
    headers.remove('Content-Type');
    final response = await _client.delete(uri, headers: headers);
    final body = _decodeResponse(response);
    if (body is Map) {
      Object? rawStatus;
      for (final entry in body.entries) {
        if (entry.key.toString().toLowerCase() == 'status') {
          rawStatus = entry.value;
          break;
        }
      }
      final status = rawStatus?.toString();
      if (status != null && status.toLowerCase() != 'sucesso_exclusao') {
        final message = body.entries
            .where(
              (entry) => [
                'mensagem_real',
                'message',
                'detail',
              ].contains(entry.key.toString().toLowerCase()),
            )
            .map((entry) => entry.value?.toString())
            .firstWhere(
              (value) => value != null && value.isNotEmpty,
              orElse: () => status,
            );
        throw ApexApiException(message ?? status);
      }
    }
  }

  Future<Map<String, String>> _headers() async => {
    'Authorization': 'Bearer ${await _getToken()}',
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<String> _getToken() async {
    if (clientId.trim().isEmpty || clientSecret.isEmpty) {
      throw const ApexApiException(
        'As credenciais OAuth não foram configuradas para este app.',
      );
    }
    final now = DateTime.now();
    if (_accessToken != null &&
        _expiresAt != null &&
        now.isBefore(_expiresAt!.subtract(const Duration(seconds: 30)))) {
      return _accessToken!;
    }

    final basic = base64Encode(utf8.encode('$clientId:$clientSecret'));
    final response = await _client.post(
      _tokenUri,
      headers: {
        'Authorization': 'Basic $basic',
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
      },
      body: {'grant_type': 'client_credentials'},
    );
    final body = _decode(response.body);
    _throwIfFailed(response.statusCode, body);
    if (body is! Map<String, dynamic> ||
        body['access_token'] is! String ||
        (body['access_token'] as String).isEmpty) {
      throw const ApexApiException(
        'O servidor OAuth não retornou um access_token válido.',
      );
    }

    _accessToken = body['access_token'] as String;
    final seconds = int.tryParse('${body['expires_in'] ?? ''}') ?? 300;
    _expiresAt = now.add(Duration(seconds: seconds));
    return _accessToken!;
  }

  dynamic _decodeResponse(http.Response response) {
    final body = _decode(response.body);
    _throwIfFailed(response.statusCode, body);
    return body;
  }

  dynamic _decode(String body) {
    if (body.trim().isEmpty) return null;
    try {
      return jsonDecode(body);
    } on FormatException {
      return body;
    }
  }

  void _throwIfFailed(int statusCode, dynamic body) {
    if (statusCode >= 200 && statusCode < 300) return;
    if (body is Map) {
      for (final key in ['message', 'error_description', 'error', 'detail']) {
        for (final entry in body.entries) {
          if (entry.key.toLowerCase() == key && entry.value != null) {
            final message = entry.value.toString().trim();
            if (message.isNotEmpty) {
              throw ApexApiException('Erro HTTP $statusCode: $message');
            }
          }
        }
      }
    }
    throw ApexApiException('A API respondeu com erro HTTP $statusCode.');
  }

  void close() => _client.close();
}

class ApexApiException implements Exception {
  const ApexApiException(this.message);
  final String message;

  @override
  String toString() => message;
}
