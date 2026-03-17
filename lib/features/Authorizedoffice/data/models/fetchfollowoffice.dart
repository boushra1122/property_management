// features/Authorizedoffice/data/models/fetchfollowoffice.dart
import 'package:property_management/core1/api/end_points.dart';

class FetchFollowOffice {
  bool? success;
  Data? data;
  String? message;
  int? statusCode;

  FetchFollowOffice({this.success, this.data, this.message, this.statusCode});

  factory FetchFollowOffice.fromJson(Map<String, dynamic> json) {
    return FetchFollowOffice(
      success: json[ApiKey.success],
      data: json[ApiKey.data] != null
          ? new Data.fromJson(json[ApiKey.data])
          : null,
      message: json[ApiKey.message],
      statusCode: json[ApiKey.statusCode],
    );
  }
}

class Data {
  List<Offices>? offices;
  String? nextPageUrl;
  String? previousPageUrl;

  Data({this.offices, this.nextPageUrl, this.previousPageUrl});

  factory Data.fromJson(Map<String, dynamic> json) {
    List<Offices>? officesList;
    if (json['offices'] != null) {
      officesList = [];
      json['offices'].forEach((v) {
        officesList!.add(Offices.fromJson(v));
      });
    }

    return Data(
      offices: officesList,
      nextPageUrl: json['nextPageUrl'],
      previousPageUrl: json['previousPageUrl'],
    );
  }
}

class Offices {
  int? id;
  String? name;
  String? email;
  String? contactPhone;
  String? image;
  String? street;
  double? rate;
  City? city;
  int? follower;

  Offices({
    this.id,
    this.name,
    this.email,
    this.contactPhone,
    this.image,
    this.street,
    this.rate,
    this.city,
    this.follower,
  });

  factory Offices.fromJson(Map<String, dynamic> json) {
    double? parsedRate;
    if (json[ApiKey.rate] != null) {
      parsedRate = (json[ApiKey.rate] is int)
          ? (json[ApiKey.rate] as int).toDouble()
          : json[ApiKey.rate] as double?;
    }
    return Offices(
      id: json[ApiKey.id],
      name: json[ApiKey.name],
      email: json[ApiKey.email],
      contactPhone: json[ApiKey.contactphone],
      image: json[ApiKey.image],
      street: json[ApiKey.street],
      rate: parsedRate,
      city: json[ApiKey.city] != null
          ? new City.fromJson(json[ApiKey.city])
          : null,
      follower: json[ApiKey.follower],
    );
  }
}

class City {
  int? id;
  String? name;
  String? state;

  City({this.id, this.name, this.state});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json[ApiKey.id],
      name: json[ApiKey.name],
      state: json[ApiKey.street],
    );
  }
}
