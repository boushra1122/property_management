import 'package:dio/dio.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/data/models/property_details_model.dart';
import 'package:property_management/features/property/data/models/property_filter_options.dart';

class PropertyRepo {
  final ApiConsumer api;

  PropertyRepo({required this.api});

  Future<PropertiesResponse> fetchProperty({String? cursor}) async {
    try {
      final response = await api.get(
        EndPoint.property,
        requiresLocale: true,
        requiresToken: true,
        queryParameters: cursor != null ? {'cursor': cursor} : null,
      );
      if (response['success'] == true) {
        return PropertiesResponse.fromJson(response);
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

  Future<PropertiesResponse> fetchPropertyByType({
    String? cursor,
    required int propertyTypeId,
  }) async {
    try {
      final response = await api.get(
        EndPoint.propertyByType,
        requiresLocale: true,
        requiresToken: true,
        queryParameters: {
          'property_type_id': propertyTypeId,
          if (cursor != null) 'cursor': cursor,
        },
      );
      if (response['success'] == true) {
        return PropertiesResponse.fromJson(response);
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

  Future<PropertiesResponse> fetchPropertyByFilter({
    required PropertyFilterOptions filter,
    String? cursor,
  }) async {
    try {
      final response = await api.get(
        EndPoint.propertyFilter,
        requiresLocale: true,
        requiresToken: true,
        queryParameters: filter.toQueryParams(cursor: cursor),
      );
      if (response['success'] == true) {
        return PropertiesResponse.fromJson(response);
      } else {
        throw response['error_message'] ??
            'Failed to fetch filtered properties';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch filtered properties';
      }
    }
  }

  Future<PropertyDetailsModel> fetchPropertyDetails({
    required int propertyOfficeId,
  }) async {
    try {
      final response = await api.get(
        '${EndPoint.propertyDetails}$propertyOfficeId',
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] == true) {
        final data = PropertyDetailsModel.fromJson(response);
        return data;
      } else {
        throw response['error_message'] ?? 'Failed to fetch property details';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch property details';
      }
    }
  }

  Future<PropertiesResponse> fetchSimilarProperty({
    String? cursor,
    required int propertyOfficeId,
  }) async {
    try {
      final response = await api.get(
        '${EndPoint.propertySimilar}$propertyOfficeId',
        requiresLocale: true,
        requiresToken: true,
        queryParameters: cursor != null ? {'cursor': cursor} : null,
      );
      if (response['success'] == true) {
        return PropertiesResponse.fromJson(response);
      } else {
        throw response['error_message'] ?? 'Failed to fetch similar properties';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch similar properties';
      }
    }
  }
}
