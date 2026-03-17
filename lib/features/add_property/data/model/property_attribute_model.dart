class PropertyAttributeModel {
  final int id;
  final String name;
  final String type;
  final List<AttributeOptionModel> options;

  PropertyAttributeModel({
    required this.id,
    required this.name,
    required this.type,
    required this.options,
  });

  factory PropertyAttributeModel.fromJson(Map<String, dynamic> json) {
    return PropertyAttributeModel(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      options: (json['options'] ?? []).map<AttributeOptionModel>((option) {
        return AttributeOptionModel.fromJson(option);
      }).toList(),
    );
  }
}

class AttributeOptionModel {
  final int id;
  final String name;

  AttributeOptionModel({required this.id, required this.name});

  factory AttributeOptionModel.fromJson(Map<String, dynamic> json) {
    return AttributeOptionModel(id: json['id'], name: json['name']);
  }
}

class PropertyAttributesResponse {
  final int propertyTypeId;
  final String propertyTypeName;
  final List<PropertyAttributeModel> attributes;

  PropertyAttributesResponse({
    required this.propertyTypeId,
    required this.propertyTypeName,
    required this.attributes,
  });

  factory PropertyAttributesResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return PropertyAttributesResponse(
      propertyTypeId: data['property_type']['id'],
      propertyTypeName: data['property_type']['name'],
      attributes: (data['property_attributes'] as List)
          .map((attr) => PropertyAttributeModel.fromJson(attr))
          .toList(),
    );
  }
}
