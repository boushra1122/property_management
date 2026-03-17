class OfficeModel {
  final int id; ////////////////////
  final String name; //////////////////
  final String image; /////////////////////////////
  final double rate;
  final CityModelOfOffice city;
  final int followersCount;

  OfficeModel({
    required this.followersCount,
    required this.id,
    required this.name,
    required this.image,
    required this.rate,
    required this.city,
  });

  factory OfficeModel.fromJson(Map<String, dynamic> json) {
    return OfficeModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      followersCount: json['followers_count'],
      rate: (json['rate'] as num).toDouble(),
      city: CityModelOfOffice.fromJson(json['city']),
    );
  }
}

class CityModelOfOffice {
  final int id;
  final String name;
  final String state;

  CityModelOfOffice({
    required this.id,
    required this.name,
    required this.state,
  });

  factory CityModelOfOffice.fromJson(Map<String, dynamic> json) {
    return CityModelOfOffice(
      id: json['id'],
      name: json['name'],
      state: json['state'],
    );
  }
}

class OfficeResponse {
  final List<OfficeModel> offices;
  final String? nextPageUrl;
  OfficeResponse({this.nextPageUrl, required this.offices});

  factory OfficeResponse.fromJson(Map<String, dynamic> json) {
    final officesJson = json['data']['offices'] as List;
    final nextUrl = json['data']['nextPageUrl'];
    final nextPageUrl = nextUrl is String ? nextUrl : null;
    return OfficeResponse(
      offices: officesJson.map((e) => OfficeModel.fromJson(e)).toList(),
      nextPageUrl: nextPageUrl,
    );
  }
}
