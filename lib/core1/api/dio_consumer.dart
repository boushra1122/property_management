// core1/api/dio_consumer.dart
import 'package:dio/dio.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/api_interceptors.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = EndPoints.baseUrl;
    dio.interceptors.add(ApiInterceptor());
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );
  }

  @override
  Future<dynamic> get(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    bool requiresToken = true,
    Map<String, dynamic>? headers,
    bool isFromData = false,
    bool requiresLocale = true,
  }) async {
    try {
      final response = await dio.get(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          extra: {
            'ngrok-skip-browser-warning': 'true',
            'requiresToken': requiresToken,
            'requiresLocale': requiresLocale,
          },
        ),
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  // 🔥 الدالة الجديدة
  @override
  Future<Response> getRaw(
    String path, {
    Map<String, dynamic>? headers,
    bool requiresToken = true,
    bool requiresLocale = true,
  }) async {
    try {
      final response = await dio.get(
        path,
        options: Options(
          headers: headers,
          extra: {
            'ngrok-skip-browser-warning': 'true',
            'requiresToken': requiresToken,
            'requiresLocale': requiresLocale,
          },
        ),
      );
      return response;
    } on DioException catch (e) {
      handleDioExceptions(e);
      rethrow;
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFromData = false,
    bool requiresToken = true,
    Map<String, dynamic>? headers,
    bool requiresLocale = true,
  }) async {
    try {
      final response = await dio.post(
        path,
        data: (isFromData && data is Map<String, dynamic>)
            ? FormData.fromMap(data)
            : data,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          extra: {
            'ngrok-skip-browser-warning': 'true',
            'requiresToken': requiresToken,
            'requiresLocale': requiresLocale,
          },
        ),
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future<dynamic> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFromData = false,
    bool requiresToken = true,
    Map<String, dynamic>? headers,
    bool requiresLocale = true,
  }) async {
    try {
      final response = await dio.patch(
        path,
        data: isFromData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          extra: {
            'ngrok-skip-browser-warning': 'true',
            'requiresToken': requiresToken,
            'requiresLocale': requiresLocale,
          },
        ),
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future<dynamic> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFromData = false,
    bool requiresToken = true,
    Map<String, dynamic>? headers,
    bool requiresLocale = true,
  }) async {
    try {
      final response = await dio.delete(
        path,
        data: isFromData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          extra: {
            'ngrok-skip-browser-warning': 'true',
            'requiresToken': requiresToken,
            'requiresLocale': requiresLocale,
          },
        ),
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }
}
