import 'package:dio/dio.dart';

class HttpService {
  final Dio _dio;

  HttpService(this._dio);

  Future<Response<dynamic>> get(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options}) async {
    return await _dio.get<dynamic>(path, data: data, queryParameters: queryParameters, options: options);
  }

  Future<Response<dynamic>> post(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options}) async {
    return await _dio.post<dynamic>(path, data: data, queryParameters: queryParameters, options: options);
  }

  Future<Response<dynamic>> put(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options}) async {
    return await _dio.put<dynamic>(path, data: data, queryParameters: queryParameters, options: options);
  }

  Future<Response<dynamic>> delete(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options}) async {
    return await _dio.delete<dynamic>(path, data: data, queryParameters: queryParameters, options: options);
  }
}
