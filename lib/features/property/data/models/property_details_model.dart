class PropertyDetailsModel {
  final num price;
  final String currency;
  final int views;
  final bool? inFavorite;
  final String createdAt;
  final String commissionType;
  final num value;
  // Property info
  final String propertyTypeName;
  final int cityId;
  final String cityName;
  final String cityState;
  final String street;
  final num area;
  final String? description;
  final String procedureType;
  final String? ownershipType;
  final String? video;
  final List<String> images;
  final List<PropertyAttribute> propertyAttributes;
  // Office info
  final int officeId;
  final String officeName;
  final String officeImage;

  PropertyDetailsModel({
    required this.createdAt,
    required this.commissionType,
    required this.value,
    this.ownershipType,
    required this.price,
    required this.currency,
    required this.views,
    required this.propertyTypeName,
    required this.cityId,
    required this.cityName,
    required this.cityState,
    required this.street,
    required this.area,
    this.inFavorite,
    this.description,
    required this.procedureType,
    this.video,
    required this.images,
    required this.propertyAttributes,
    required this.officeId,
    required this.officeName,
    required this.officeImage,
  });

  factory PropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final details = data['details'];
    final property = details['property'];
    final office = details['office'];

    return PropertyDetailsModel(
      inFavorite: details['in_favorite'] ?? null,
      price: details['price'],
      currency: details['currency'],
      views: details['views'],
      commissionType: details['commission_type'],
      value: details['value'],
      createdAt: details['created_at'],
      propertyTypeName: property['property_type']['name'],
      cityId: property['city']['id'],
      cityName: property['city']['name'],
      cityState: property['city']['state'],
      street: property['street'],
      area: property['area'],
      description: property['description'],
      procedureType: property['procedure_type'],
      ownershipType: property['ownership_type'],
      video: property['video'],
      images: (property['images'] as List<dynamic>)
          .map((e) => e['image'] as String)
          .toList(),
      propertyAttributes: (property['property_attributes'] as List<dynamic>)
          .map((e) => PropertyAttribute.fromJson(e))
          .toList(),
      officeId: office['id'],
      officeName: office['name'],
      officeImage: office['image'],
    );
  }
}

class PropertyAttribute {
  final int id;
  final String name;
  final String type;
  final String value;

  PropertyAttribute({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
  });

  factory PropertyAttribute.fromJson(Map<String, dynamic> json) {
    return PropertyAttribute(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      value: json['value'],
    );
  }
}
