class MyPropertyModel {
  final int id;
  final String propertyTypeName;
  final String procedureType;
  final String cityName;
  final String state;
  final List<String> images;
  final String createdAt;

  MyPropertyModel({
    required this.id,
    required this.propertyTypeName,
    required this.procedureType,
    required this.cityName,
    required this.state,
    required this.images,
    required this.createdAt,
  });

  factory MyPropertyModel.fromJson(Map<String, dynamic> json) {
    return MyPropertyModel(
      id: json['id'],
      propertyTypeName: json['property_type']['name'],
      procedureType: json['procedure_type'],
      cityName: json['city']['name'],
      state: json['city']['state'],
      images: (json['images'] as List)
          .map((img) => img['image'] as String)
          .toList(),
      createdAt: json['created_at'],
    );
  }
}

class MyPropertyResponse {
  final List<MyPropertyModel> properties;
  final String? nextPageUrl;

  MyPropertyResponse({required this.properties, required this.nextPageUrl});

  factory MyPropertyResponse.fromJson(Map<String, dynamic> json) {
    final propertiesJson = json['data']['properties'] as List? ?? [];
    final nextPageUrl = json['data']['nextPageUrl'];

    return MyPropertyResponse(
      properties: propertiesJson
          .map((e) => MyPropertyModel.fromJson(e))
          .toList(),
      nextPageUrl: nextPageUrl,
    );
  }
}
