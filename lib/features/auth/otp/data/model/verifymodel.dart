// features/auth/otp/data/model/verifymodel.dart
import 'package:property_management/core1/api/end_points.dart';

class VerifyModel {
  final bool success;
  final String message;
  final int statusCode;

  VerifyModel({
    required this.success,
    required this.message,
    required this.statusCode,
  });

  factory VerifyModel.fromJson(Map<String, dynamic> json) {
    return VerifyModel(
      success: json[ApiKey.success],
      message: json[ApiKey.message],
      statusCode: json[ApiKey.statusCode],
    );
  }
}
