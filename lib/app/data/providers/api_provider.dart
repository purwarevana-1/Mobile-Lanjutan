import 'package:get/get.dart';

import '../../core/constants/api_constants.dart';
import '../../core/services/storage_service.dart';
import '../../core/utils/api_exception.dart';

class ApiProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = ApiConstants.baseUrl;
    httpClient.timeout = ApiConstants.timeout;
    httpClient.defaultContentType = 'application/json';

    httpClient.addRequestModifier<dynamic>((request) {
      request.headers['Accept'] = 'application/json';
      final token = Get.find<StorageService>().token;
      if (token != null && token.isNotEmpty) {
        request.headers['Authorization'] = 'Bearer $token';
      }
      return request;
    });
    super.onInit();
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) =>
      _send(() => post(ApiConstants.register, {
            'name': name,
            'email': email,
            'password': password,
            'password_confirmation': password,
            'device_name': ApiConstants.deviceName,
          }));

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) =>
      _send(() => post(ApiConstants.login, {
            'email': email,
            'password': password,
            'device_name': ApiConstants.deviceName,
          }));

  Future<Map<String, dynamic>> me() => _send(() => get(ApiConstants.me));

  Future<Map<String, dynamic>> dashboard() => _send(() => get(ApiConstants.dashboard));

  Future<Map<String, dynamic>> logout() =>
      _send(() => post(ApiConstants.logout, <String, dynamic>{}));

  Future<Map<String, dynamic>> _send(Future<Response> Function() request) async {
    final Response res;
    try {
      res = await request();
    } catch (_) {
      throw const ApiException('Tidak dapat terhubung ke server.');
    }

    final code = res.statusCode;
    if (code == null) {
      throw const ApiException('Tidak dapat terhubung ke server. Periksa koneksi Anda.');
    }

    final body = res.body;
    final json = body is Map ? Map<String, dynamic>.from(body) : <String, dynamic>{};

    if (code >= 200 && code < 300) return json;

    final errors = <String, String>{};
    final raw = json['errors'];
    if (raw is Map) {
      raw.forEach((k, v) {
        if (v is List && v.isNotEmpty) errors[k.toString()] = v.first.toString();
      });
    }

    throw ApiException(_messageFor(code, errors, json), statusCode: code, fieldErrors: errors);
  }

  String _messageFor(int code, Map<String, String> errors, Map<String, dynamic> json) {
    if (errors.isNotEmpty) return errors.values.first;
    final serverMsg = json['message']?.toString() ?? '';
    switch (code) {
      case 400:
        return serverMsg.isNotEmpty ? serverMsg : 'Permintaan tidak valid (400).';
      case 401:
        return 'Sesi tidak valid. Silakan masuk kembali.';
      case 403:
        return 'Akses ditolak (403).';
      case 404:
        return 'Layanan tidak ditemukan (404).';
      case 429:
        return 'Terlalu banyak percobaan. Server sedang sibuk, coba lagi sebentar lagi.';
      case 503:
        return 'Server sedang sibuk. Coba lagi beberapa saat lagi.';
    }
    if (code >= 500) return 'Terjadi gangguan di server ($code). Coba lagi nanti.';
    return serverMsg.isNotEmpty ? serverMsg : 'Terjadi kesalahan ($code).';
  }
}
