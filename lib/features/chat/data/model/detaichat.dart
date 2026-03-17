// features/chat/data/model/detaichat.dart
class DetailChat {
  bool? success;
  Data? data;
  String? message;
  int? statusCode;

  DetailChat({this.success, this.data, this.message, this.statusCode});

  factory DetailChat.fromJson(Map<String, dynamic> json) {
    return DetailChat(
      success: json['success'],
      data: json['data'] != null ? new Data.fromJson(json['data']) : null,
      message: json['message'],
      statusCode: json['status_code'],
    );
  }
}

class Data {
  Chat? chat;
  List<Messages>? messages;
  Null nextPageUrl;
  Null previousPageUrl;

  Data({this.chat, this.messages, this.nextPageUrl, this.previousPageUrl});
  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      chat: json['chat'] != null ? Chat.fromJson(json['chat']) : null,
      messages: json['messages'] != null
          ? (json['messages'] as List).map((v) => Messages.fromJson(v)).toList()
          : null,
      nextPageUrl: json['nextPageUrl'],
      previousPageUrl: json['previousPageUrl'],
    );
  }
}

class Chat {
  int? id;
  Office? office;
  String? updatedAt;

  Chat({this.id, this.office, this.updatedAt});

  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(
      id: json['id'],
      office: json['office'] != null
          ? new Office.fromJson(json['office'])
          : null,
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

class Messages {
  int? id;
  String? senderType;
  String? message;
  String? createdAt;


  Messages({this.id, this.senderType, this.message, this.createdAt, });

  factory Messages.fromJson(Map<String, dynamic> json) {
    return Messages(
      id: json['id'],
      senderType: json['sender_type'],
      message: json['message'] ?? json['text'], // يدعم النص من Socket.io
      createdAt: json['created_at'] ?? json['time'], // يدعم الوقت من Socket.io
      
    );
  }

 
}
