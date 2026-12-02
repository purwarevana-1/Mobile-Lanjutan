import 'package:get_storage/get_storage.dart';

class StorageService {
  static const _tokenKey = 'token';
  static const _userKey = 'user';

  final GetStorage _box = GetStorage();

  String? get token => _box.read<String>(_tokenKey);
  bool get hasToken => (token ?? '').isNotEmpty;

  Map<String, dynamic>? get user {
    final v = _box.read(_userKey);
    return v is Map ? Map<String, dynamic>.from(v) : null;
  }

  Future<void> saveSession(String token, Map<String, dynamic> user) async {
    await _box.write(_tokenKey, token);
    await _box.write(_userKey, user);
  }

  Future<void> saveUser(Map<String, dynamic> user) => _box.write(_userKey, user);

  Future<void> clear() async {
    await _box.remove(_tokenKey);
    await _box.remove(_userKey);
  }
}
