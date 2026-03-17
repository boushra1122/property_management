// features/chat/data/model/getlistofchat.dart
// ignore: camel_case_types
class getlistofchat {
  bool? success;
  Data? data;
  String? message;
  int? statusCode;

  getlistofchat({this.success, this.data, this.message, this.statusCode});

  factory getlistofchat.fromJson(Map<String, dynamic> json) {
    return getlistofchat(
      success: json['success'],
      data: json['data'] != null ? new Data.fromJson(json['data']) : null,
      message: json['message'],
      statusCode: json['status_code'],
    );
  }
}

class Data {
  List<Chats>? chats;
  Null nextPageUrl;
  Null previousPageUrl;

  Data({this.chats, this.nextPageUrl, this.previousPageUrl});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      chats: json['chats'] != null
          ? (json['chats'] as List).map((v) => Chats.fromJson(v)).toList()
          : null,
      nextPageUrl: json['nextPageUrl'],
      previousPageUrl: json['previousPageUrl'],
    );
  }
}

class Chats {
  int? id;
  Office? office;
  String? lastMessage;
  String? updatedAt;

  Chats({this.id, this.office, this.lastMessage, this.updatedAt});

  factory Chats.fromJson(Map<String, dynamic> json) {
    return Chats(
      id: json['id'],
      office: json['office'] != null ? Office.fromJson(json['office']) : null,
      lastMessage: json['lastMessage'],
      updatedAt: json['updated_at'],
    );
  }
}

class Office {
  int? id;
  String? name;
  String? image;

  Office({this.id, this.name, this.image});

  factory Office.fromJson(Map<String, dynamic> json) {
    return Office(id: json['id'], name: json['name'], image: json['image']);
  }
}
