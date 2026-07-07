import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists auth token/role. Falls back to memory if native plugins
/// are unavailable (e.g. hot reload after adding a package).
class TokenStorage {
  TokenStorage._();

  static const _initTimeout = Duration(seconds: 6);

  static SharedPreferences? _prefs;
  static String? _memoryToken;
  static String? _memoryRole;
  static bool _warned = false;
  static Completer<void>? _initCompleter;

  static Future<void> init() async {
    if (_prefs != null) return;

    final inFlight = _initCompleter;
    if (inFlight != null) {
      return inFlight.future.timeout(_initTimeout, onTimeout: () {});
    }

    final completer = Completer<void>();
    _initCompleter = completer;

    try {
      _prefs = await SharedPreferences.getInstance().timeout(_initTimeout);
    } catch (e) {
      _prefs = null;
      if (!_warned && kDebugMode) {
        _warned = true;
        debugPrint(
          'TokenStorage: SharedPreferences unavailable ($e). '
          'Stop the app and run "flutter run" for a full rebuild.',
        );
      }
    } finally {
      if (!completer.isCompleted) {
        completer.complete();
      }
      _initCompleter = null;
    }
  }

  static Future<String?> readToken() async {
    await init();
    return _prefs?.getString('auth_token') ?? _memoryToken;
  }

  static Future<void> writeToken(String token) async {
    await init();
    _memoryToken = token;
    await _prefs?.setString('auth_token', token);
  }

  static Future<void> clear() async {
    await init();
    _memoryToken = null;
    _memoryRole = null;
    await _prefs?.remove('auth_token');
    await _prefs?.remove('auth_role');
  }

  static Future<void> writeRole(String role) async {
    await init();
    _memoryRole = role;
    await _prefs?.setString('auth_role', role);
  }

  static Future<String?> readRole() async {
    await init();
    return _prefs?.getString('auth_role') ?? _memoryRole;
  }
}
