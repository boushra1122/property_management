// features/guide/data/model/statesmodel.dart
import 'package:property_management/core1/api/end_points.dart';

class StatesModel {
  final bool? success;
  final String? message;
  final int? statusCode;
  final Data? data;

  StatesModel({this.success, this.message, this.statusCode, this.data});

  factory StatesModel.fromJson(Map<String, dynamic> json) {
    // طباعة الرد للتأكد من شكله
    // print("StatesModel response: $json");

    return StatesModel(
      success: json[ApiKey.success] as bool?,
      message: json[ApiKey.message] as String?,
      statusCode: json[ApiKey.statusCode] as int?,
      data: (json[ApiKey.data] is Map<String, dynamic>)
          ? Data.fromJson(json[ApiKey.data])
          : null,
    );
  }
}

class Data {
  final List<States>? states;

  Data({this.states});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      states: (json[ApiKey.states] is List)
          ? (json[ApiKey.states] as List)
                .where((x) => x is Map<String, dynamic>)
                .map((x) => States.fromJson(x as Map<String, dynamic>))
                .toList()
          : [],
    );
  }
}

class States {
  final int? id;
  final String? name;

  States({this.id, this.name});

  factory States.fromJson(Map<String, dynamic> json) {
    return States(
      id: json[ApiKey.id] is int
          ? json[ApiKey.id]
          : int.tryParse("${json[ApiKey.id]}"),
      name: json[ApiKey.name] as String?,
    );
  }
}
