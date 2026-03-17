// features/guide/data/model/citymodel.dart
import 'package:property_management/core1/api/end_points.dart';

class CityModel {
  bool? success;
  String? message;
  int? statusCode;
  Data? data;

  CityModel({this.success, this.message, this.statusCode, this.data});

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      success: json[ApiKey.success],
      message: json[ApiKey.message],
      statusCode: json[ApiKey.statusCode],
      data: json[ApiKey.data] != null ? Data.fromJson(json[ApiKey.data]) : null,
    );
  }
}

class Data {
  List<Cities>? cities;
  String? nextPageUrl;
  String? previousPageUrl;

  Data({this.cities, this.nextPageUrl, this.previousPageUrl});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      cities: json[ApiKey.cities] != null
          ? (json[ApiKey.cities] as List)
                .map((v) => Cities.fromJson(v))
                .toList()
          : null,
      nextPageUrl: json[ApiKey.nextPageUrl],
      previousPageUrl: json[ApiKey.previousPageUrl],
    );
  }
}

class Cities {
  int? id;
  String? name;
  String? state;
  String? description; //  بشرى أضفنا الوصف

  Cities({this.id, this.name, this.state, this.description});

  factory Cities.fromJson(Map<String, dynamic> json) {
    return Cities(
      id: json[ApiKey.id],
      name: json[ApiKey.name],
      state: json[ApiKey.state],
      description: json[ApiKey.description], // جلب الوصف إذا موجود بشرى
    );
  }
}
