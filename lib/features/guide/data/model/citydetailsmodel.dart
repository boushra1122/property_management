// features/guide/data/model/citydetailsmodel.dart
import 'package:property_management/core1/api/end_points.dart';

class CityDetailModel {
  final bool? success;
  final Data? data;
  final String? message;
  final int? statusCode;

  CityDetailModel({this.success, this.data, this.message, this.statusCode});

  factory CityDetailModel.fromJson(Map<String, dynamic> json) {
    return CityDetailModel(
      success: json[ApiKey.success],
      data: json[ApiKey.data] != null ? Data.fromJson(json[ApiKey.data]) : null,
      message: json[ApiKey.message],
      statusCode: json[ApiKey.statusCode],
    );
  }
}

class Data {
  final City? city;

  Data({this.city});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      city: json[ApiKey.city] != null ? City.fromJson(json[ApiKey.city]) : null,
    );
  }
}

class City {
  final int? id;
  final String? name;
  final String? description;
  final String? state;

  City({this.id, this.name, this.description, this.state});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json[ApiKey.id],
      name: json[ApiKey.name],
      description: json[ApiKey.description],
      state: json[ApiKey.state],
    );
  }
}
