// features/chat/presentation/manager/cubit/chat_cubit.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/chat/data/model/detaichat.dart';
import 'package:property_management/features/chat/data/model/getlistofchat.dart';


part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ApiConsumer api;

  ChatCubit(this.api) : super(ChatInitial());

  
  Map<int, List<Messages>> messagesMap = {};
   List<Chats>? chats;

  DetailChat? chatDetail;

  Future<void> fetchChat({int? chatId, int? receiverId}) async {
    emit(GetDetailChatLoading());
    try {
      String endpoint;
      Map<String, dynamic> queryParams = {};

      if (chatId != null) {
        endpoint = EndPoints.detailchat.replaceFirst("{chat}", chatId.toString());
      } else if (receiverId != null) {
        endpoint = EndPoints.detailchatbyoffice;
        queryParams['receiver_id'] = receiverId.toString();
      } else {
        emit(GetDetailChatFailure(errMessage: "chatId or receiverId must be provided"));
        return;
      }

      final response = await api.get(
        endpoint,
        queryParameters: queryParams,
        requiresToken: true,
        requiresLocale: true,
      );

      final detailChat = DetailChat.fromJson(response);

      if (detailChat.success == true && detailChat.data != null) {
        chatDetail = detailChat;

        final id = receiverId ?? chatDetail!.data!.chat!.id!;
        messagesMap[id] = detailChat.data!.messages ?? [];

        emit(GetDetailChatSuccess(chatDetail: detailChat));
      } else {
        emit(GetDetailChatFailure(errMessage: detailChat.message ?? "Unknown error"));
      }
    } on ServerException catch (e) {
      emit(GetDetailChatFailure(errMessage: e.errModel.errorMessage));
    }
  }

  Future<void> sendMessageToOffice({required int receiverId, required String message}) async {
    emit(SendMessageLoading());
    try {
      final body = {'receiver_id': receiverId.toString(), 'message': message};

      final response = await api.post(
        EndPoints.sendimmage,
        data: body,
        requiresToken: true,
        requiresLocale: true,
      );

      if (response['success'] == true) {
      
        await fetchChat(receiverId: receiverId);
        emit(SendMessageSuccess());
      } else {
        emit(SendMessageFailure(errMessage: response['message'] ?? "Failed to send message"));
      }
    } on ServerException catch (e) {
      emit(SendMessageFailure(errMessage: e.errModel.errorMessage));
    }
  }





  Future<void> fetchUserChats({String? cursor}) async {
  emit(GetChatLoading());
  try {
    final queryParams = <String, dynamic>{};
    if (cursor != null) queryParams['cursor'] = cursor;

    final response = await api.get(
      EndPoints.listofchat,
      queryParameters: queryParams,
      requiresToken: true,
      requiresLocale: true,
    );

    final listChat = getlistofchat.fromJson(response);

    if (listChat.success == true && listChat.data != null) {
      
        chats = listChat.data!.chats ?? [];

      emit(GetChatSuccess(chats: chats!));
    } else {
      emit(GetChatFailure(errMessage: listChat.message ?? "Unknown error"));
    }
  } on ServerException catch (e) {
    emit(GetChatFailure(errMessage: e.errModel.errorMessage));
  }
}


Future<bool> deleteChat(int chatId) async {
  try {
    final endpoint = EndPoints.deleteChat.replaceFirst("{chat}", chatId.toString());

    final response = await api.delete(
      endpoint,
      requiresToken: true,
      requiresLocale: true,
    );

    if (response['success'] == true) {
   
      chats?.removeWhere((c) => c.id == chatId);

      return true; 
    } else {
      return false; 
    }
  } on ServerException {
    return false;
  }
}


}
