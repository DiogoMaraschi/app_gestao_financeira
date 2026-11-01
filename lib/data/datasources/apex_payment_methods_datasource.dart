import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/apex_payment_method.dart';

class ApexPaymentMethodsDataSource {
  ApexPaymentMethodsDataSource({
    required this.clientId,
    required this.clientSecret,
    required this.username,
    http.Client? client,
  }) : _client = client ?? http.Client();

  static final Uri _tokenUri = Uri.parse(
    'https://oracleapex.com/ords/projeto_integrador/oauth/token',
  );
  static final Uri _paymentTypesUri = Uri.parse(
    'https://oracleapex.com/ords/projeto_integrador/financeiro/payment_type',
  );

  final String clientId;
  final String clientSecret;
  final String username;
  final http.Client _client;
  String? _accessToken;
  DateTime? _expiresAt;

  Future<List<ApexPaymentMethod>> getPaymentMethods() async {
    final token = await _getToken();
    final response = await _client.get(
      _paymentTypesUri,
      headers: _jsonHeaders(token),
    );
    final body = _decode(response.body);
    _throwIfFailed(response.statusCode, body);
    return _rows(body)
        .whereType<Map>()
        .map(
          (row) => ApexPaymentMethod.fromJson(Map<String, dynamic>.from(row)),
        )
        .toList();
  }

  Future<void> addPaymentMethod(String name) async {
    final token = await _getToken();
    final response = await _client.post(
      _paymentTypesUri,
      headers: _jsonHeaders(token),
      body: jsonEncode({'name': name, 'status': 'A', 'created_by': username}),
    );
    _throwIfFailed(response.statusCode, _decode(response.body));
  }

  Future<void> updatePaymentMethod(String id, String name) async {
    final token = await _getToken();
    final uri = _paymentTypesUri.replace(
      path: '${_paymentTypesUri.path}/${Uri.encodeComponent(id)}',
    );
    final response = await _client.put(
      uri,
      headers: _jsonHeaders(token),
      body: jsonEncode({'name': name, 'status': 'A'}),
    );
    final body = _decode(response.body);
    _throwIfFailed(response.statusCode, body);
    _throwIfUpdateFailed(body);
  }

  Future<void> deletePaymentMethod(String id) async {
    final token = await _getToken();
    final uri = _paymentTypesUri.replace(
      path: '${_paymentTypesUri.path}/${Uri.encodeComponent(id)}',
    );
    final response = await _client.delete(uri, headers: _jsonHeaders(token));
    final body = _decode(response.body);
    _throwIfFailed(response.statusCode, body);
    _throwIfDeleteFailed(body);
  }

  Map<String, String> _jsonHeaders(String token) => {
    'Authorization': 'Bearer $token',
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

  void _throwIfDeleteFailed(dynamic body) {
    if (body is! Map) return;
    String? status;
    String? message;
    for (final entry in body.entries) {
      final key = entry.key.toString().toLowerCase();
      if (key == 'status') {
        status = entry.value?.toString();
      } else if (['mensagem_real', 'message', 'detail'].contains(key)) {
        message = entry.value?.toString();
      }
    }
    if (status != null && status.toLowerCase() != 'sucesso_exclusao') {
      throw ApexApiException(message ?? status);
    }
  }

  void _throwIfUpdateFailed(dynamic body) {
    if (body is! Map) return;
    String? status;
    String? message;
    for (final entry in body.entries) {
      final key = entry.key.toString().toLowerCase();
      if (key == 'status') {
        status = entry.value?.toString();
      } else if (['mensagem_real', 'message', 'detail'].contains(key)) {
        message = entry.value?.toString();
      }
    }
    if (status != null && status.toLowerCase() != 'sucesso_atualizacao') {
      throw ApexApiException(message ?? status);
    }
  }

  List<dynamic> _rows(dynamic body) {
    if (body is List) return body;
    if (body is Map) {
      for (final key in ['items', 'data', 'results', 'rows']) {
        for (final entry in body.entries) {
          if (entry.key.toLowerCase() == key) {
            if (entry.value is List) return entry.value as List;
            if (entry.value is Map) return _rows(entry.value);
          }
        }
      }
      return [body];
    }
    if (body == null) return const [];
    throw const ApexApiException(
      'A resposta da API não contém uma lista reconhecida.',
    );
  }

  dynamic _decode(String body) {
    if (body.trim().isEmpty) return null;
    try {
      return jsonDecode(body);
    } on FormatException {
      return body;
    }
  }

  void close() => _client.close();
}

class ApexApiException implements Exception {
  const ApexApiException(this.message);
  final String message;

  @override
  String toString() => message;
}
