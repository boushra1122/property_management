import 'dart:io';
import 'package:dio/dio.dart';

class AddPropertyRequestModel {
  final int cityId;
  final String street;
  final num area;
  final String? description;
  final String procedureType;
  final String? ownershipType;
  final File? ownershipImage;
  final List<File> images;
  final File? video;
  final int propertyTypeId;
  final Map<int, dynamic> propertyAttributes;

  AddPropertyRequestModel({
    required this.cityId,
    required this.street,
    required this.area,
    required this.procedureType,
    required this.images,
    required this.propertyTypeId,
    required this.propertyAttributes,
    this.description,
    this.ownershipType,
    this.ownershipImage,
    this.video,
  });

  Future<FormData> toFormData() async {
    final formDataMap = <String, dynamic>{
      'city_id': cityId,
      'street': street,
      'area': area,
      'procedure_type': procedureType,
      'property_type_id': propertyTypeId,
      if (description != null) 'description': description,
      if (ownershipType != null) 'ownership_type': ownershipType,
      if (ownershipImage != null)
        'ownership_image': await MultipartFile.fromFile(
          ownershipImage!.path,
        ),
      if (video != null)
        'video': await MultipartFile.fromFile(
          video!.path,
        ),
      'images[]': await Future.wait(
        images.map(
          (image) => MultipartFile.fromFile(
            image.path,
          ),
        ),
      ),
    };
    for (final entry in propertyAttributes.entries) {
      formDataMap['property_attributes[${entry.key}]'] = entry.value;
    }
    return FormData.fromMap(formDataMap);
  }
}
