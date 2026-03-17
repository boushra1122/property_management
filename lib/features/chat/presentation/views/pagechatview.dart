// features/chat/presentation/views/pagechatview.dart
import 'package:flutter/material.dart';
import 'package:property_management/features/chat/presentation/views/widgets/pagechatviewbody.dart';

class Pagechatview extends StatelessWidget {
  
  final int? chatId;
  final String? immage;
   final String? officename;

   Pagechatview({super.key, this.chatId, this.immage, this.officename});

  @override
  Widget build(BuildContext context) {
    return PageChatViewBody(chatId: chatId,image: immage,officename: officename,);
  }
}
