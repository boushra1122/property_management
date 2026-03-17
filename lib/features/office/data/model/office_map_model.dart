class OfficeMapModel {
  final int id;
  final String name;
  final double latitude;
  final double longitude;

  OfficeMapModel({
    required this.latitude,
    required this.longitude,
    required this.id,
    required this.name,
  });

  factory OfficeMapModel.fromJson(Map<String, dynamic> json) {
    return OfficeMapModel(
      id: json['id'],
      name: json['name'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}

class OfficeMapResponse {
  final List<OfficeMapModel> offices;
  OfficeMapResponse({required this.offices});

  factory OfficeMapResponse.fromJson(Map<String, dynamic> json) {
    final officesJson = json['data']['offices'] as List;
    return OfficeMapResponse(
      offices: officesJson.map((e) => OfficeMapModel.fromJson(e)).toList(),
    );
  }
}
