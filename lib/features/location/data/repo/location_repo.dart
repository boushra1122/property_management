import 'package:dio/dio.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/features/location/data/models/city_model.dart';
import 'package:property_management/features/location/data/models/state_model.dart';

class LocationRepo {
  final ApiConsumer api;

  LocationRepo({required this.api});

  Future<List<StateModel>> fetchStates() async {
    try {
      final response = await api.get(
        EndPoint.state,
        requiresLocale: true,
        requiresToken: false,
      );
      if (response['success'] == true) {
        final data = StatesResponse.fromJson(response);
        return data.states;
      } else {
        throw response['error_message'] ?? 'Failed to fetch states';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch states';
      }
    }
  }

  Future<CitiesResponse> fetchCitiesWithCursor({int? page}) async {
    try {
      final response = await api.get(
        EndPoint.city,
        requiresLocale: true,
        requiresToken: false,
        queryParameters: page != null ? {'page': page} : null,
      );
      if (response['success'] == true) {
        return CitiesResponse.fromJson(response);
      } else {
        throw response['error_message'] ?? 'Failed to fetch cities';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch cities';
      }
    }
  }

  Future<CitiesResponse> fetchCitiesByStateWithCursor({
    required int stateId,
    int? page,
  }) async {
    try {
      final response = await api.get(
        EndPoint.cityByState,
        requiresLocale: true,
        requiresToken: false,
        queryParameters: page != null
            ? {'page': page, 'state_id': stateId}
            : {'state_id': stateId},
      );
      if (response['success'] == true) {
        return CitiesResponse.fromJson(response);
      } else {
        throw response['error_message'] ?? 'Failed to fetch cities by state';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch cities by state';
      }
    }
  }
}
