import 'package:property_management/features/location/data/models/city_model.dart';

class OfficeDetailsModel {
  final int id;
  final String name;
  final String email;
  final String contactPhone;
  final String image;
  final String street;
  final double rate;
  final int followersCount;
  final CityModel city;
  final num? rating;
  final bool? isFollowed;

  OfficeDetailsModel({
    required this.followersCount,
    this.isFollowed,
    required this.id,
    this.rating,
    required this.name,
    required this.email,
    required this.contactPhone,
    required this.image,
    required this.street,
    required this.rate,
    required this.city,
  });

  factory OfficeDetailsModel.fromJson(Map<String, dynamic> json) {
    return OfficeDetailsModel(
      id: json['data']['office']['id'],
      isFollowed: json['data']['is_followed'] ?? null,
      name: json['data']['office']['name'],
      email: json['data']['office']['email'],
      contactPhone: json['data']['office']['contact_phone'],
      image: json['data']['office']['image'],
      street: json['data']['office']['street'],
      rate: (json['data']['office']['rate'] as num).toDouble(),
      followersCount: json['data']['office']['followers_count'],
      city: CityModel.fromJson(json['data']['office']['city']),
      rating: json['data']['rating'] ?? null,
    );
  }
}
