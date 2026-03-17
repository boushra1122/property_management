import 'package:dio/dio.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/auth/register/data/models/register_model.dart';

class RegisterRepo {
  final ApiConsumer api;

  RegisterRepo({required this.api});

  Future<void> register(RegisterModel request) async {
    try {
      final response = await api.post(
        EndPoint.register,
        data: request.toFormData(),
        requiresToken: false,
        requiresLocale: true,
      );
      if (response['success'] != true) {
        throw ServerException(
          errModel: response['error_message'] ?? 'Register Failed, try again',
        );
      }
    } catch (e) {
      if (e is DioException) {
        throw ServerException(
          errModel: e.response?.data['error_message'] ?? 'Unexpected error',
        );
      } else if (e is ServerException) {
        throw e;
      } else {
        throw 'Registration failed, try again';
      }
    }
  }
}
