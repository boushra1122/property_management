import 'package:dio/dio.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/functions/get_device_name.dart';
import 'package:property_management/core/functions/get_local_ip.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/auth/login/data/model/login_model.dart';

class LoginRepo {
  final ApiConsumer api;

  LoginRepo({required this.api});

  Future<void> login(LoginModel request) async {
    try {
      final deviceNameFuture = getDeviceName();
      final ipFuture = getLocalIp();
      final deviceName = await deviceNameFuture;
      final ip = await ipFuture;
      final response = await api.post(
        EndPoint.login,
        data: request.toFormData(),
        requiresToken: false,
        headers: {'device_name': deviceName, 'X-Client-IP': ip},
      );
      if (response['success'] != true) {
        throw ServerException(
          errModel: response['error_message'] ?? 'Login Failed, try again',
        );
      } else if (response['success'] == true) {
        final String accessToken = response['data']['accessToken'];
        final String refreshToken = response['data']['refreshToken'];
        await CacheHelper.saveData(key: ApiKey.accessToken, value: accessToken);
        await CacheHelper.saveData(
          key: ApiKey.refreshToken,
          value: refreshToken,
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
        throw 'Login Failed, try again';
      }
    }
  }
}
