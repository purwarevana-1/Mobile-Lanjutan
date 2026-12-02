import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConstants {
  ApiConstants._();

  static const String _port = '8000';
  static const String? _lanHost = null;

  static String get baseUrl {
    final host = _lanHost ?? _defaultHost;
    return 'http://$host:$_port/api';
  }

  static String get _defaultHost {
    if (kIsWeb) return 'localhost';
    // Fallback untuk non-web (android emulator pakai 10.0.2.2, lainnya localhost)
    // Karena dart:io tidak tersedia di web, platform check dilakukan via conditional import
    return 'localhost';
  }

  static const String register = '/register';
  static const String login = '/login';
  static const String me = '/me';
  static const String logout = '/logout';
  static const String dashboard = '/dashboard';

  static const String deviceName = 'mobile';
  static const Duration timeout = Duration(seconds: 20);
}
