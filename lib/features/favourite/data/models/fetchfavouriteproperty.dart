// features/favourite/data/models/fetchfavouriteproperty.dart
import 'package:property_management/core1/api/end_points.dart';

class FetchFavouriteProperty {
  bool? success;
  Data? data;
  String? message;
  int? statusCode;

  FetchFavouriteProperty({
    this.success,
    this.data,
    this.message,
    this.statusCode,
  });

  factory FetchFavouriteProperty.fromJson(Map<String, dynamic> json) {
    return FetchFavouriteProperty(
      success: json[ApiKey.success],
      data: json[ApiKey.data] != null ? Data.fromJson(json[ApiKey.data]) : null,
      message: json[ApiKey.message],
      statusCode: _parseInt(json[ApiKey.statusCode]),
    );
  }
}

class Data {
  List<PropertyOffices>? propertyOffices;
  String? nextPageUrl;
  String? previousPageUrl;

  Data({this.propertyOffices, this.nextPageUrl, this.previousPageUrl});

  factory Data.fromJson(Map<String, dynamic> json) {
    List<PropertyOffices>? officesList;
    if (json['propertyOffices'] != null) {
      officesList = [];
      json['propertyOffices'].forEach((v) {
        officesList!.add(PropertyOffices.fromJson(v));
      });
    }

    return Data(
      propertyOffices: officesList,
      nextPageUrl: json[ApiKey.nextPageUrl],
      previousPageUrl: json[ApiKey.previousPageUrl],
    );
  }
}

class PropertyOffices {
  int? id;
  String? status;
  int? price;
  String? currency;
  int? views;
  String? commissionType;
  int? value;
  String? createdAt;
  Property? property;
  Office? office;

  PropertyOffices({
    this.id,
    this.status,
    this.price,
    this.currency,
    this.views,
    this.commissionType,
    this.value,
    this.createdAt,
    this.property,
    this.office,
  });

  factory PropertyOffices.fromJson(Map<String, dynamic> json) {
    return PropertyOffices(
      id: _parseInt(json[ApiKey.id]),
      status: json[ApiKey.status],
      price: _parseInt(json[ApiKey.price]),
      currency: json[ApiKey.currency],
      views: _parseInt(json[ApiKey.views]),
      commissionType: json[ApiKey.commissiontype],
      value: _parseInt(json[ApiKey.value]),
      createdAt: json[ApiKey.createdat],
      property: json[ApiKey.property] != null
          ? Property.fromJson(json[ApiKey.property])
          : null,
      office: json[ApiKey.office] != null
          ? Office.fromJson(json[ApiKey.office])
          : null,
    );
  }
}

class Property {
  int? id;
  PropertyType? propertyType;
  City? city;
  String? procedureType;
  List<Images>? images;

  Property({
    this.id,
    this.propertyType,
    this.city,
    this.procedureType,
    this.images,
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    return Property(
      id: _parseInt(json[ApiKey.id]),
      propertyType: json[ApiKey.propertytype] != null
          ? PropertyType.fromJson(json[ApiKey.propertytype])
          : null,
      city: json[ApiKey.city] != null ? City.fromJson(json[ApiKey.city]) : null,
      procedureType: json[ApiKey.proceduretype],
      images: json[ApiKey.images] != null
          ? (json[ApiKey.images] as List)
                .map((v) => Images.fromJson(v))
                .toList()
          : [],
    );
  }
}

class PropertyType {
  int? id;
  String? name;

  PropertyType({this.id, this.name});

  factory PropertyType.fromJson(Map<String, dynamic> json) {
    return PropertyType(
      id: _parseInt(json[ApiKey.id]),
      name: json[ApiKey.name],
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
      id: _parseInt(json[ApiKey.id]),
      name: json[ApiKey.name],
      state: json[ApiKey.state],
    );
  }
}

class Images {
  int? id;
  String? image;

  Images({this.id, this.image});

  factory Images.fromJson(Map<String, dynamic> json) {
    return Images(id: _parseInt(json[ApiKey.id]), image: json[ApiKey.image]);
  }
}

class Office {
  int? id;
  String? name;
  String? image;

  Office({this.id, this.name, this.image});

  factory Office.fromJson(Map<String, dynamic> json) {
    return Office(
      id: _parseInt(json[ApiKey.id]),
      name: json[ApiKey.name],
      image: json[ApiKey.image],
    );
  }
}

int? _parseInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}
