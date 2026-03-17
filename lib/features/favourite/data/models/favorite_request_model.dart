import 'package:dio/dio.dart';

class FavoriteRequestModel {
  final int propertyOfficeId;

  FavoriteRequestModel({required this.propertyOfficeId});

  Future<FormData> toFormData() async {
    final formDataMap = <String, dynamic>{
      'property_office_id': propertyOfficeId,
    };
    return FormData.fromMap(formDataMap);
  }
}
