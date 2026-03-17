import 'package:dio/dio.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/features/add_property/data/model/add_property_request_model.dart';
import 'package:property_management/features/add_property/data/model/add_with_office_request_model.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';
import 'package:property_management/features/add_property/data/model/my_property_model.dart';
import 'package:property_management/features/add_property/data/model/property_attribute_model.dart';
import 'package:property_management/features/add_property/data/model/property_type_model.dart';
import 'package:property_management/features/add_property/data/model/update_property_request_model.dart';

class AddPropertyRepo {
  final ApiConsumer api;
  AddPropertyRepo({required this.api});

  Future<List<List<PropertyTypeModel>>> fetchPropertyType() async {
    try {
      final response = await api.get(
        EndPoint.addPropertyPropertyTypes,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: false,
      );
      if (response['success'] == true) {
        final data = PropertyTypeRespose.fromJson(response);
        return data.propertyTypes;
      } else {
        throw response['error_message'] ?? 'Failed to fetch property type';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch property type';
      }
    }
  }

  Future<PropertyAttributesResponse> fetchAttributesByType(
    int propertyTypeId,
  ) async {
    try {
      final response = await api.get(
        EndPoint.addPropertyProAttributes,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: false,
        queryParameters: {'property_type_id': propertyTypeId},
      );
      if (response['success'] == true) {
        return PropertyAttributesResponse.fromJson(response);
      } else {
        throw response['error_message'] ??
            'Failed to fetch property attributes';
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch property attributes';
      }
    }
  }

  Future<int> addProperty(AddPropertyRequestModel model) async {
    try {
      final formData = await model.toFormData();
      final response = await api.post(
        EndPoint.addProperty,
        data: formData,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] == true) {
        return response['data']['property_id'];
      } else {
        throw Exception('Failed to add property');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to add property';
      }
    }
  }

  Future<void> shareWithOffice(
    AddWithOfficeRequestModel model,
    int propertyId,
  ) async {
    try {
      final formData = await model.toFormDataMap();
      final response = await api.post(
        '${EndPoint.addPropertyWithOffice}$propertyId',
        data: formData,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to share with office');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to share with office';
      }
    }
  }

  Future<MyPropertyResponse> fetchMyProperties({String? cursor}) async {
    try {
      final response = await api.get(
        EndPoint.myProperties,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
        queryParameters: cursor != null ? {'cursor': cursor} : null,
      );
      if (response['success'] == true) {
        return MyPropertyResponse.fromJson(response);
      } else {
        throw response['error_message'] ??
            Exception('Failed to fetch your properties');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to fetch your properties';
      }
    }
  }

  Future<MyPropertyDetailsModel> fetchMyPropertyDetails(int id) async {
    try {
      final response = await api.get(
        '${EndPoint.myPropertyDetails}$id',
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] == true) {
        final data = response;
        return MyPropertyDetailsModel.fromJson(data['data']['property']);
      } else {
        throw response['error_message'] ??
            Exception('Failed to load property details');
      }
    } catch (e) {
      throw Exception('Dio error: $e');
    }
  }

  Future<void> cancelMyProperty(int propertyId) async {
    try {
      final response = await api.delete(
        '${EndPoint.myPropertyDelete}$propertyId',
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to delete property');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to delete property';
      }
    }
  }

  Future<void> cancelShareWithOffice(int propertyOfficeId) async {
    try {
      final response = await api.delete(
        '${EndPoint.editPropertyUnShare}$propertyOfficeId',
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to un share with office');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to un share with office';
      }
    }
  }

  Future<void> cancelImageFromMyProperty(int propertyImageId) async {
    try {
      final response = await api.delete(
        '${EndPoint.editPropertyDeleteImage}$propertyImageId',
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to delete this image');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to delete this image';
      }
    }
  }

  Future<void> cancelVideoFromMyProperty(int propertyId) async {
    try {
      final response = await api.delete(
        '${EndPoint.editPropertyDeleteVideo}$propertyId',
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to delete video');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to delete video';
      }
    }
  }

  Future<void> editProperty(
    UpdatePropertyRequestModel model,
    int propertyId,
  ) async {
    try {
      final formData = await model.toFormData();
    final response = await api.post(
        '${EndPoint.myPropertyUpdate}$propertyId',
        data: formData,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to update property');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to update property';
      }
    }
  }
}
