class MyPropertyDetailsModel {
  final int id;
  final PropertyType propertyType;
  final City city;
  final String street;
  final num area;
  final String? description;
  final String procedureType;
  final String? ownershipType;
  final String? ownershipImage;
  final String createdAt;
  final String? video;
  final List<PropertyImage> images;
  final List<PropertyAttribute> propertyAttributes;
  final List<PropertyOffice> propertyOffices;

  MyPropertyDetailsModel({
    required this.id,
    required this.propertyType,
    required this.city,
    required this.street,
    required this.area,
    this.description,
    required this.procedureType,
    this.ownershipType,
    this.ownershipImage,
    required this.createdAt,
    this.video,
    required this.images,
    required this.propertyAttributes,
    required this.propertyOffices,
  });

  factory MyPropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    return MyPropertyDetailsModel(
      id: json['id'],
      propertyType: PropertyType.fromJson(json['property_type']),
      city: City.fromJson(json['city']),
      street: json['street'],
      area: json['area'],
      description: json['description'],
      procedureType: json['procedure_type'],
      ownershipType: json['ownership_type'],
      ownershipImage: json['ownership_image'],
      createdAt: json['created_at'],
      video: json['video'],
      images: (json['images'] as List)
          .map((img) => PropertyImage.fromJson(img))
          .toList(),
      propertyAttributes: (json['property_attributes'] as List)
          .map((attr) => PropertyAttribute.fromJson(attr))
          .toList(),
      propertyOffices: (json['property_offices'] as List)
          .map((office) => PropertyOffice.fromJson(office))
          .toList(),
    );
  }
}

class PropertyType {
  final int id;
  final String name;

  PropertyType({required this.id, required this.name});

  factory PropertyType.fromJson(Map<String, dynamic> json) {
    return PropertyType(id: json['id'], name: json['name']);
  }
}

class City {
  final int id;
  final String name;
  final String state;

  City({required this.id, required this.name, required this.state});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(id: json['id'], name: json['name'], state: json['state']);
  }
}

class PropertyImage {
  final int id;
  final String imageUrl;

  PropertyImage({required this.id, required this.imageUrl});

  factory PropertyImage.fromJson(Map<String, dynamic> json) {
    return PropertyImage(id: json['id'], imageUrl: json['image']);
  }
}

class PropertyAttribute {
  final int id;
  final String name;
  final String value;
  final String type;

  PropertyAttribute({
    required this.id,
    required this.name,
    required this.value,
    required this.type,
  });

  factory PropertyAttribute.fromJson(Map<String, dynamic> json) {
    return PropertyAttribute(
      id: json['id'],
      name: json['name'],
      value: json['value'],
      type: json['type'],
    );
  }
}

class PropertyOffice {
  final int propertyOfficeId;
  final String status;
  final num? price;
  final String? currency;
  final int? views;
  final String? commissionType;
  final num? value;
  final String createdAt;
  final Office office;

  PropertyOffice({
    required this.propertyOfficeId,
    required this.status,
    this.price,
    this.currency,
    this.views,
    this.commissionType,
    this.value,
    required this.createdAt,
    required this.office,
  });

  factory PropertyOffice.fromJson(Map<String, dynamic> json) {
    return PropertyOffice(
      propertyOfficeId: json['id'],
      status: json['status'],
      price: json['price'],
      currency: json['currency'],
      views: json['views'],
      commissionType: json['commission_type'],
      value: json['value'],
      createdAt: json['created_at'],
      office: Office.fromJson(json['office']),
    );
  }
}

class Office {
  final int id;
  final String name;
  final String image;

  Office({required this.id, required this.name, required this.image});

  factory Office.fromJson(Map<String, dynamic> json) {
    return Office(id: json['id'], name: json['name'], image: json['image']);
  }
}
