import 'dart:io';

import 'package:property_management/features/add_property/data/model/add_property_request_model.dart';

class AddPropertyMapper {
  static AddPropertyRequestModel toRequestModel({
    required int cityId,
    required String street,
    required num area,
    required String description,
    required String procedureType,
    String? ownershipType,
    File? ownershipImage,
    required List<File> images,
    File? video,
    required int propertyTypeId,
    required Map<int, dynamic> attributes,
  }) {
    return AddPropertyRequestModel(
      cityId: cityId,
      street: street,
      area: area,
      description: description,
      procedureType: procedureType,
      ownershipType: procedureType == 'Sale' ? ownershipType : null,
      ownershipImage: procedureType == 'Sale' ? ownershipImage : null,
      images: images,
      video: video,
      propertyTypeId: propertyTypeId,
      propertyAttributes: attributes,
    );
  }
}
