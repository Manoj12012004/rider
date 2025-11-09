import 'package:dio/dio.dart';
import 'dart:developer' as developer;
import '../constants/api_constants.dart';

class ApiClient {
  static final Dio _dio =
      Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
            sendTimeout: const Duration(seconds: 30),
            validateStatus: (status) => status! < 500,
          ),
        )
        ..interceptors.add(
          LogInterceptor(
            requestBody: true,
            responseBody: true,
            error: true,
            logPrint: (obj) => developer.log(obj.toString()),
          ),
        );

  static Future<Response> post(String path, Map<String, dynamic> data) async {
    try {
      await Future.delayed(
        const Duration(seconds: 1),
      ); // Simulate network delay
      return Response(
        requestOptions: RequestOptions(path: path),
        data: {"success": true},
        statusCode: 200,
      );
    } catch (e) {
      rethrow;
    }
  }

  static Future<Response> get(String path) async {
    try {
      await Future.delayed(
        const Duration(seconds: 1),
      ); // Simulate network delay
      return await _dio.get(path);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Response> put(String path, Map<String, dynamic> data) async {
    try {
      return await _dio.put(path, data: data);
    } catch (e) {
      rethrow;
    }
  }
}
