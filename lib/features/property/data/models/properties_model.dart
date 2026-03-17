class PropertiesModel {
  final int id;////////////////
  final num price;
  final int views;/////////////////////////
  final String propertyTypeName;
  final int cityId;
  final String cityName;
  final String cityState;
  final String procedureType;
  final List<String> images;
  final String? officeName;
  final String currency;
  final String createdAt;///////////////////////////////

  PropertiesModel({
    required this.createdAt,
    required this.currency,
    required this.id,
    required this.price,
    required this.views,
    required this.propertyTypeName,////////////////////////
    required this.cityId,//////////////////////////////
    required this.cityName,/////////////////////
    required this.cityState,////////////////////
    required this.procedureType,////////////////////////
    required this.images,
    this.officeName,
  });

  factory PropertiesModel.fromJson(Map<String, dynamic> json) {
    return PropertiesModel(
      id: json['id'],
      price: json['price'],
      createdAt: json['created_at'],
      currency: json['currency'],
      views: json['views'],
      propertyTypeName: json['property']['property_type']['name'],
      cityId: json['property']['city']['id'],
      cityName: json['property']['city']['name'],
      cityState: json['property']['city']['state'],
      procedureType: json['property']['procedure_type'],
      images: (json['property']['images'] as List<dynamic>)
          .map((e) => e['image'] as String)
          .toList(),
      officeName: json['office'] != null ? json['office']['name'] : null,
    );
  }
}

class PropertiesResponse {
  final List<PropertiesModel> properties;
  final String? nextPageUrl;
  PropertiesResponse({this.nextPageUrl, required this.properties});

  factory PropertiesResponse.fromJson(Map<String, dynamic> json) {
    final officesJson = json['data']['PropertyOffices'] as List;
    final nextUrl = json['data']['nextPageUrl'];
    final nextPageUrl = nextUrl is String ? nextUrl : null;
    return PropertiesResponse(
      properties: officesJson.map((e) => PropertiesModel.fromJson(e)).toList(),
      nextPageUrl: nextPageUrl,
    );
  }
}
