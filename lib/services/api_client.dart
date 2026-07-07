import 'dart:convert';
import 'dart:async';

import 'package:gift_box/core/api_config.dart';
import 'package:gift_box/services/api_exception.dart';
import 'package:http/http.dart' as http;
import 'package:gift_box/services/token_storage.dart';

class ApiClient {
  ApiClient({String? baseUrl, Duration? timeout})
      : _baseUrl = baseUrl ?? ApiConfig.baseUrl,
        _timeout = timeout ?? const Duration(seconds: 20);

  final String _baseUrl;
  final Duration _timeout;
  String? _token;

  String? get token => _token;

  Future<void> loadToken() async {
    _token = await TokenStorage.readToken();
  }

  Future<void> saveToken(String token) async {
    _token = token;
    await TokenStorage.writeToken(token);
  }

  Future<void> clearToken() async {
    _token = null;
    await TokenStorage.clear();
  }

  Future<void> saveRole(String role) async {
    await TokenStorage.writeRole(role);
  }

  Future<String?> loadRole() async {
    return TokenStorage.readRole();
  }

  Map<String, String> get _headers => {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  Future<void> _ensureToken() async {
    if (_token == null) {
      _token = await TokenStorage.readToken();
    }
  }

  Future<Map<String, dynamic>> get(String path) async {
    await _ensureToken();
    try {
      final response = await http
          .get(
            Uri.parse('$_baseUrl$path'),
            headers: _headers,
          )
          .timeout(_timeout);
      return _decode(response);
    } on TimeoutException {
      throw ApiException('network_error');
    }
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    await _ensureToken();
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl$path'),
            headers: _headers,
            body: body == null ? null : jsonEncode(body),
          )
          .timeout(_timeout);
      return _decode(response);
    } on FormatException {
      throw ApiException('server_error');
    } on TimeoutException {
      throw ApiException('network_error');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('network_error');
    }
  }

  Future<Map<String, dynamic>> patch(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    await _ensureToken();
    final encodedBody = body == null ? null : jsonEncode(body);
    var response = await http
        .patch(
          Uri.parse('$_baseUrl$path'),
          headers: _headers,
          body: encodedBody,
        )
        .timeout(_timeout);

    if (response.statusCode == 401 || response.statusCode == 405) {
      response = await http
          .post(
            Uri.parse('$_baseUrl$path'),
            headers: {
              ..._headers,
              'X-HTTP-Method-Override': 'PATCH',
            },
            body: encodedBody,
          )
          .timeout(_timeout);
    }

    return _decode(response);
  }

  Future<Map<String, dynamic>> delete(String path) async {
    await _ensureToken();
    var response = await http
        .delete(
          Uri.parse('$_baseUrl$path'),
          headers: _headers,
        )
        .timeout(_timeout);

    if (response.statusCode == 401 || response.statusCode == 405) {
      response = await http
          .post(
            Uri.parse('$_baseUrl$path'),
            headers: {
              ..._headers,
              'X-HTTP-Method-Override': 'DELETE',
            },
          )
          .timeout(_timeout);
    }

    return _decode(response);
  }

  Map<String, dynamic> _decode(http.Response response) {
    Map<String, dynamic>? data;
    if (response.body.isNotEmpty) {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        data = decoded;
      }
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data ?? {};
    }

    final message = _errorMessage(data, response.statusCode);
    throw ApiException(message, response.statusCode);
  }

  String _errorMessage(Map<String, dynamic>? data, int statusCode) {
    final errors = data?['errors'];
    if (errors is Map) {
      for (final entry in errors.entries) {
        final value = entry.value;
        if (value is List && value.isNotEmpty) {
          return value.first.toString();
        }
      }
    }

    final raw = data?['message']?.toString().trim();
    if (raw != null && raw.isNotEmpty) {
      return raw;
    }

    return _fallbackMessage(statusCode);
  }

  String _fallbackMessage(int statusCode) {
    switch (statusCode) {
      case 403:
        return 'forbidden';
      case 401:
        return 'unauthenticated';
      case 404:
        return 'not_found';
      default:
        return 'Request failed ($statusCode)';
    }
  }
}
