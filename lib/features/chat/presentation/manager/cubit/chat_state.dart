// features/chat/presentation/manager/cubit/chat_state.dart
part of 'chat_cubit.dart';

sealed class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

final class ChatInitial extends ChatState {}

final class GetDetailChatSuccess extends ChatState {
  final DetailChat chatDetail;
  const GetDetailChatSuccess({required this.chatDetail});
}

final class GetDetailChatFailure extends ChatState {
  final String errMessage;
  const GetDetailChatFailure({required this.errMessage});
}

final class GetDetailChatLoading extends ChatState {}

final class GetChatSuccess extends ChatState {
  final List<Chats> chats;
  const GetChatSuccess({required this.chats});
}

final class GetChatFailure extends ChatState {
  final String errMessage;

  const GetChatFailure({required this.errMessage});
}

final class GetChatLoading extends ChatState {}

final class SendMessageSuccess extends ChatState {}

final class SendMessageFailure extends ChatState {
  final String errMessage;
  const SendMessageFailure({required this.errMessage});
}

final class SendMessageLoading extends ChatState {}
