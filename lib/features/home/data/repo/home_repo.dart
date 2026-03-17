import 'package:dio/dio.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/features/home/data/models/properties_reels_model.dart';

class HomeRepo {
  final ApiConsumer api;

  HomeRepo({required this.api});

  Future<PropertiesReelsResponse> fetchPropertiesReels({String? cursor}) async {
    try {
      final response = await api.get(
        EndPoint.propertiesReels,
        requiresLocale: true,
        requiresToken: true,
        queryParameters: cursor != null ? {'cursor': cursor} : null,
      );
      if (response['success'] == true) {
        return PropertiesReelsResponse.fromJson(response);
      } else {
        throw response['error_message'] ?? 'Failed to fetch properties';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch properties';
      }
    }
  }
}
