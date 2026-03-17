import 'dart:io';
import 'package:dio/dio.dart';

class UpdatePropertyRequestModel {
  final int? cityId;
  final String? street;
  final num? area;
  final String? description;
  final String? procedureType;
  final String? ownershipType;
  final File? ownershipImage;
  final List<File>? images;
  final File? video;
  final Map<int, dynamic>? propertyAttributes;

  UpdatePropertyRequestModel({
    this.cityId,
    this.street,
    this.area,
    this.procedureType,
    this.images,
    this.propertyAttributes,
    this.description,
    this.ownershipType,
    this.ownershipImage,
    this.video,
  });

  Future<FormData> toFormData() async {
    final formDataMap = <String, dynamic>{
      if (cityId != null) 'city_id': cityId,
      if (street != null) 'street': street,
      if (area != null) 'area': area,
      if (procedureType != null) 'procedure_type': procedureType,
      if (description != null) 'description': description,
      if (ownershipType != null) 'ownership_type': ownershipType,
      if (ownershipImage != null)
        'ownership_image': await MultipartFile.fromFile(ownershipImage!.path),
      if (video != null) 'video': await MultipartFile.fromFile(video!.path),
      if (images != null)
        'images[]': await Future.wait(
          images!.map((image) => MultipartFile.fromFile(image.path)),
        ),
    };
    if (propertyAttributes != null) {
      for (final entry in propertyAttributes!.entries) {
        formDataMap['property_attributes[${entry.key}]'] = entry.value;
      }
    }
    return FormData.fromMap(formDataMap);
  }

  UpdatePropertyRequestModel copyWith({
    int? cityId,
    String? street,
    num? area,
    String? description,
    String? procedureType,
    String? ownershipType,
    File? ownershipImage,
    List<File>? images,
    File? video,
    Map<int, dynamic>? propertyAttributes,
  }) {
    return UpdatePropertyRequestModel(
      cityId: cityId ?? this.cityId,
      street: street ?? this.street,
      area: area ?? this.area,
      description: description ?? this.description,
      procedureType: procedureType ?? this.procedureType,
      ownershipType: ownershipType ?? this.ownershipType,
      ownershipImage: ownershipImage ?? this.ownershipImage,
      images: images ?? this.images,
      video: video ?? this.video,
      propertyAttributes: propertyAttributes ?? this.propertyAttributes,
    );
  }
}
