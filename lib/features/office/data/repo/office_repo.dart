import 'package:dio/dio.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/features/office/data/model/office_details_model.dart';
import 'package:property_management/features/office/data/model/office_model.dart';
import 'package:property_management/features/office/data/model/office_filter_options.dart';
import 'package:property_management/features/office/data/model/office_map_model.dart';
import 'package:property_management/features/office/data/model/office_rating_request_model.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';

class OfficeRepo {
  final ApiConsumer api;

  OfficeRepo({required this.api});

  Future<OfficeResponse> fetchOffice({String? cursor}) async {
    try {
      final response = await api.get(
        EndPoint.officeGet,
        requiresLocale: true,
        requiresToken: true,
        queryParameters: cursor != null ? {'cursor': cursor} : null,
      );
      if (response['success'] == true) {
        return OfficeResponse.fromJson(response);
      } else {
        throw response['error_message'] ?? 'Failed to fetch offices';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch offices';
      }
    }
  }

  Future<OfficeDetailsModel> fetchOfficeDetails({required int id}) async {
    try {
      final response = await api.get(
        '${EndPoint.officeDetails}$id',
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] == true) {
        final data = OfficeDetailsModel.fromJson(response);
        return data;
      } else {
        throw response['error_message'] ?? 'Failed to fetch office details';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch office details';
      }
    }
  }

  Future<List<OfficeModel>> fetchOfficeSearch({required String query}) async {
    try {
      final response = await api.get(
        '${EndPoint.officeSearch}$query',
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] == true) {
        final data = OfficeResponse.fromJson(response);
        return data.offices;
      } else {
        throw response['error_message'] ?? 'Failed to fetch offices';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch offices';
      }
    }
  }

  Future<OfficeResponse> fetchOfficesByFilter({
    required OfficeFilterOptions filter,
    int? page,
  }) async {
    try {
      final response = await api.get(
        EndPoint.officeFilter,
        requiresLocale: true,
        requiresToken: true,
        queryParameters: filter.toQueryParams(page: page),
      );
      if (response['success'] == true) {
        return OfficeResponse.fromJson(response);
      } else {
        throw response['error_message'] ?? 'Failed to fetch filtered offices';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch filtered offices';
      }
    }
  }

  Future<PropertiesResponse> fetchPropertyByOffice({
    String? cursor,
    required int officeId,
  }) async {
    try {
      final response = await api.get(
        EndPoint.propertyByOffice,
        requiresLocale: true,
        requiresToken: true,
        queryParameters: {
          'office_id': officeId,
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

  Future<void> addRating(OfficeRatingRequestModel model) async {
    try {
      final formData = await model.toFormData();
      final response = await api.post(
        EndPoint.ratingAdd,
        data: formData,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed add rating');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed add rating';
      }
    }
  }

  Future<void> updateRating(OfficeRatingRequestModel model) async {
    try {
      final formData = await model.toFormData();
      final response = await api.post(
        EndPoint.ratingEdit,
        data: formData,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed edit rating');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed edit rating';
      }
    }
  }

  Future<void> cancelRating(OfficeUnRatingRequestModel model) async {
    try {
      final response = await api.delete(
        EndPoint.ratingDelete,
        data: {'office_id': model.officeId},
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to delete rating');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to delete rating';
      }
    }
  }

  Future<OfficeResponse> fetchMoreFollowedOffices() async {
    try {
      final response = await api.get(
        EndPoint.officeMoreFollowed,
        requiresLocale: true,
        requiresToken: false,
      );
      if (response['success'] == true) {
        return OfficeResponse.fromJson(response);
      } else {
        throw response['error_message'] ?? 'Failed to fetch offices';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch offices';
      }
    }
  }

  Future<OfficeMapResponse> fetchOfficesMap() async {
    try {
      final response = await api.get(
        EndPoint.officeMap,
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] == true) {
        return OfficeMapResponse.fromJson(response);
      } else {
        throw response['error_message'] ?? 'Failed to fetch offices';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch offices';
      }
    }
  }
}
