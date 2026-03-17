import 'package:dio/dio.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/functions/get_device_name.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';

class LogoutRepo {
  final DioConsumer api;

  LogoutRepo({required this.api});

  Future<void> logout() async {
    try {
      final deviceName = await getDeviceName();
      final response = await api.post(
        EndPoint.logout,
        headers: {'device_name': deviceName},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] == true) {
        await CacheHelper.removeData(key: ApiKey.accessToken);
        await CacheHelper.removeData(key: ApiKey.refreshToken);
      } else if (response['success'] != true) {
        throw ServerException(
          errModel: response['error_message'] ?? 'Logout Failed, try again',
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
        throw 'Logout Failed, try again';
      }
    }
  }
}
