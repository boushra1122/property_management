// core1/errors/error_models.dart

import 'package:property_management/core1/api/end_points.dart';

class ErrorModel {
  final bool success;
  final String errorMessage;
  final int statusCode;

  ErrorModel({
    required this.success,
    required this.errorMessage,
    required this.statusCode,
  });

  factory ErrorModel.fromJson(Map<String, dynamic> json) {
    return ErrorModel(
      success: json[ApiKey.success],
      errorMessage: json[ApiKey.errorMessage] ?? "Unknown error",
      statusCode: json[ApiKey.statusCode],
    );
  }
}
