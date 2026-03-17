class PropertiesReelsModel {
  final int id;
  final num area;
  final int views;
  final String propertyTypeName;
  final int cityId;
  final String cityName;
  final String cityState;
  final String procedureType;
  final String video;
  final String createdAt;

  PropertiesReelsModel({
    required this.id,
    required this.area,
    required this.views,
    required this.propertyTypeName,
    required this.cityId,
    required this.cityName,
    required this.cityState,
    required this.procedureType,
    required this.video,
    required this.createdAt,
  });
  factory PropertiesReelsModel.fromJson(Map<String, dynamic> json) {
    return PropertiesReelsModel(
      id: json['id'],
      area: json['property']['area'],
      createdAt: json['created_at'],
      views: json['views'],
      propertyTypeName: json['property']['property_type']['name'],
      cityId: json['property']['city']['id'],
      cityName: json['property']['city']['name'],
      cityState: json['property']['city']['state'],
      procedureType: json['property']['procedure_type'],
      video: json['property']['video'] ?? "",
    );
  }
}

class PropertiesReelsResponse {
  final List<PropertiesReelsModel> properties;
  final String? nextPageUrl;
  PropertiesReelsResponse({this.nextPageUrl, required this.properties});

  factory PropertiesReelsResponse.fromJson(Map<String, dynamic> json) {
    final officesJson = json['data']['PropertyOffices'] as List;
    final nextUrl = json['data']['nextPageUrl'];
    final nextPageUrl = nextUrl is String ? nextUrl : null;
    return PropertiesReelsResponse(
      properties: officesJson
          .map((e) => PropertiesReelsModel.fromJson(e))
          .toList(),
      nextPageUrl: nextPageUrl,
    );
  }
}
