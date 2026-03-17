class CityModel {
  final int id;
  final String name;
  final String state;

  CityModel({required this.id, required this.name, required this.state});

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(id: json['id'], name: json['name'], state: json['state']);
  }
}

class CitiesResponse {
  final List<CityModel> cities;
  final String? nextPageUrl;

  CitiesResponse({required this.cities, this.nextPageUrl});

  factory CitiesResponse.fromJson(Map<String, dynamic> json) {
    final cityJson = json['data']['cities'] as List;

    final nextUrl = json['data']['nextPageUrl'];
    final nextPageUrl = nextUrl is String ? nextUrl : null;

    return CitiesResponse(
      cities: cityJson.map((e) => CityModel.fromJson(e)).toList(),
      nextPageUrl: nextPageUrl,
    );
  }
}
