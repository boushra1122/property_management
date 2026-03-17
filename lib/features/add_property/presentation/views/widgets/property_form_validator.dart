import 'dart:io';

class PropertyFormValidator {
  static List<String> validate({
    required int? selectedCityId,
    required String? selectedProcedureType,
    required String street,
    required List<File> selectedImages,
    required Map<int, dynamic> selectedAttributes,
    required String? selectedOwnershipType,
    required File? ownershipImageFile,
  }) {
    List<String> missingFields = [];

    if (selectedCityId == null) missingFields.add("City");
    if (selectedProcedureType == null) missingFields.add("Procedure Type");
    if (street.trim().isEmpty) missingFields.add("Street");
    if (selectedImages.isEmpty) missingFields.add("Images");
    if (selectedAttributes.isEmpty) missingFields.add("Attributes");

    if (selectedProcedureType == 'Sale') {
      if (selectedOwnershipType == null) missingFields.add("Ownership Type");
      if (ownershipImageFile == null) missingFields.add("Ownership Image");
    }

    return missingFields;
  }
}
