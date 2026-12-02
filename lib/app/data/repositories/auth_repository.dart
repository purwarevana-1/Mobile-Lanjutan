import '../../core/utils/api_exception.dart';
import '../models/user_model.dart';
import '../providers/api_provider.dart';

class AuthResult {
  final String token;
  final UserModel user;
  const AuthResult(this.token, this.user);
}

class AuthRepository {
  final ApiProvider _api;
  AuthRepository(this._api);

  Future<AuthResult> login(String email, String password) async {
    final json = await _api.login(email: email, password: password);
    return _toResult(json);
  }

  Future<AuthResult> register(String name, String email, String password) async {
    final json = await _api.register(name: name, email: email, password: password);
    return _toResult(json);
  }

  Future<UserModel> me() async {
    final json = await _api.me();
    try {
      final data = json['data'] is Map ? json['data'] : json;
      return UserModel.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (_) {
      throw const ApiException('Format data user tidak valid.');
    }
  }

  Future<void> logout() async {
    await _api.logout();
  }

  AuthResult _toResult(Map<String, dynamic> json) {
    try {
      final token = json['token'] as String;
      final user = UserModel.fromJson(Map<String, dynamic>.from(json['user'] as Map));
      return AuthResult(token, user);
    } catch (_) {
      throw const ApiException('Respons server tidak sesuai.');
    }
  }
}
