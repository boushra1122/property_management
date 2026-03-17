import 'package:dio/dio.dart';

class FollowRequestModel {
  final int officeId;

  FollowRequestModel({required this.officeId});

  Future<FormData> toFormData() async {
    final formDataMap = <String, dynamic>{'office_id': officeId};
    return FormData.fromMap(formDataMap);
  }
}
