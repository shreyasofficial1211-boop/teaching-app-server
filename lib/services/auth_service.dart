import 'package:dio/dio.dart';
import 'api_client.dart';
import '../models/user.dart';

class AuthService {
  final ApiClient api;
  AuthService(this.api);

  Future<User?> login(String email, String password) async {
    try {
      final resp = await api.post('/auth/login', {
        'email': email,
        'password': password,
      });
      if (resp.statusCode == 200 && resp.data['success'] == true) {
        final userJson = resp.data['user'];
        return User.fromJson(Map<String, dynamic>.from(userJson));
      }
    } on DioError catch (e) {
      rethrow;
    }
    return null;
  }

  Future<User?> signup(String name, String email, String password) async {
    try {
      final resp = await api.post('/auth/signup', {
        'name': name,
        'email': email,
        'password': password,
      });
      if (resp.statusCode == 201 && resp.data['success'] == true) {
        return User.fromJson(Map<String, dynamic>.from(resp.data['user']));
      }
    } on DioError catch (e) {
      rethrow;
    }
    return null;
  }
}
