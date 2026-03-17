import 'package:dio/dio.dart';

class OfficeRatingRequestModel {
  final int officeId;
  final num rating;
  OfficeRatingRequestModel({required this.rating, required this.officeId});

  Future<FormData> toFormData() async {
    final formDataMap = <String, dynamic>{
      'office_id': officeId,
      'rate': rating,
    };
    return FormData.fromMap(formDataMap);
  }
}

class OfficeUnRatingRequestModel {
  final int officeId;
  OfficeUnRatingRequestModel({required this.officeId});

  Future<FormData> toFormData() async {
    final formDataMap = <String, dynamic>{'office_id': officeId};
    return FormData.fromMap(formDataMap);
  }
}
