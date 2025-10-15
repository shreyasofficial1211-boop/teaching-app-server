import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiClient {
  late final Dio _dio;
  ApiClient() {
    final base = dotenv.env['API_URL'] ?? 'http://localhost:3000';
    _dio = Dio(BaseOptions(baseUrl: base));
    _dio.interceptors.add(
      LogInterceptor(responseBody: true, requestBody: true),
    );
  }

  Future<Response> get(String endpoint) => _dio.get(endpoint);
  Future<Response> post(String endpoint, Map<String, dynamic> data) =>
      _dio.post(endpoint, data: data);
  Future<Response> put(String endpoint, Map<String, dynamic> data) =>
      _dio.put(endpoint, data: data);
  Future<Response> patch(String endpoint, Map<String, dynamic> data) =>
      _dio.patch(endpoint, data: data);
  Future<Response> delete(String endpoint) => _dio.delete(endpoint);
}
