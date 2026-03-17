// features/auth/Editprofile&setting/data/model/profilemodel.dart
// ignore: camel_case_types
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/features/guide/data/model/citymodel.dart';

// ignore: camel_case_types
class ProfileModel {
  bool? success;
  Data? data;
  String? message;
  int? statusCode;

  ProfileModel({this.success, this.data, this.message, this.statusCode});

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      success: json[ApiKey.success],
      data: json[ApiKey.data] != null
          // ignore: unnecessary_new
          ? new Data.fromJson(json[ApiKey.data])
          : null,
      message: json[ApiKey.message],
      statusCode: json[ApiKey.statusCode],
    );
  }
}

class Data {
  User? user;

  Data({this.user});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      user: json[ApiKey.user] != null
          // ignore: unnecessary_new
          ? new User.fromJson(json[ApiKey.user])
          : null,
    );
  }
}

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? emailVerifiedAt;
  String? contactPhone;
  String? image;
  String? gender;
  String? birthDate;
  String? job;
  String? street;
  Cities? city;

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.emailVerifiedAt,
    this.contactPhone,
    this.image,
    this.gender,
    this.birthDate,
    this.job,
    this.street,
    this.city,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json[ApiKey.id],
      firstName: json[ApiKey.firstname],
      lastName: json[ApiKey.lastname],
      email: json[ApiKey.email],
      emailVerifiedAt: json[ApiKey.emailverifiedat],
      contactPhone: json[ApiKey.contactphone],
      image: json[ApiKey.image],
      gender: json[ApiKey.gender],
      birthDate: json[ApiKey.birthdate],
      job: json[ApiKey.job],
      street: json[ApiKey.street],
      city: json[ApiKey.city] != null
          ? Cities.fromJson(json[ApiKey.city])
          : null,
    );
  }
}
