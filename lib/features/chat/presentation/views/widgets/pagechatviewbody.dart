import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart';
import 'package:property_management/features/chat/data/model/detaichat.dart';
import 'package:property_management/features/chat/presentation/manager/cubit/chat_cubit.dart';

class PageChatViewBody extends StatefulWidget {
  final int? chatId;
  final String? image;
  final String? officename;

  const PageChatViewBody({super.key, this.chatId, this.image, this.officename});

  @override
  State<PageChatViewBody> createState() => _PageChatViewBodyState();
}

class _PageChatViewBodyState extends State<PageChatViewBody> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late List<Messages> themessages;
  late int chatId;
  late String immage;
  late String name;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final chatCubit = context.read<ChatCubit>();

    immage = widget.image ?? '';
    name = widget.officename ?? '';
    chatId = widget.chatId ?? 0;

    
    themessages = chatCubit.messagesMap[chatId] ?? [];

  
    _fetchMessages();
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _fetchMessages();
    });
  }

  Future<void> _fetchMessages() async {
    final chatCubit = context.read<ChatCubit>();
    await chatCubit.fetchChat(receiverId: chatId);

    if (!mounted) return;

    setState(() {
      final serverMessages = chatCubit.messagesMap[chatId] ?? [];
      serverMessages.sort((a, b) => a.id!.compareTo(b.id!));
      themessages = List.from(serverMessages);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;
    final chatCubit = context.read<ChatCubit>();
    // ignore: unused_local_variable
    final profileCubit = context.read<ProfileCubit>();
    final msgText = _controller.text.trim();

    if (!mounted) return;

   
    final currentMessages = chatCubit.messagesMap[chatId] ?? [];
    currentMessages.add(
      Messages(
        message: msgText,
        senderType: "User",
        createdAt: TimeOfDay.now().format(context),
      ),
    );
    chatCubit.messagesMap[chatId] = currentMessages;

    setState(() {
      themessages = List.from(currentMessages);
    });

    _controller.clear();

    await chatCubit.sendMessageToOffice(receiverId: chatId, message: msgText);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileCubit = context.read<ProfileCubit>();
    final userImage = profileCubit.userimage ?? '';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal.shade700,
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(immage)),
            const SizedBox(width: 8),
            Flexible(child: Text(name, style: const TextStyle(color: Colors.white))),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: themessages.length,
              itemBuilder: (context, index) {
                final message = themessages[index];
                final bool isUser = message.senderType == "User";

                return Align(
                  alignment: isUser ? Alignment.centerLeft : Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment: isUser ? MainAxisAlignment.start : MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (isUser)
                        CircleAvatar(radius: 18, backgroundImage: NetworkImage(userImage)),
                      if (isUser) const SizedBox(width: 6),
                      Flexible(
                        child: Column(
                          crossAxisAlignment:
                              isUser ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isUser ? Colors.teal.shade700 : Colors.grey.shade500,
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: Text(
                                message.message ?? '',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              message.createdAt ?? '',
                              style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                            ),
                          ],
                        ),
                      ),
                      if (!isUser) const SizedBox(width: 6),
                      if (!isUser)
                        CircleAvatar(radius: 18, backgroundImage: NetworkImage(immage)),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Colors.grey.shade300,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(hintText: "message here...", border: InputBorder.none),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.teal.shade700),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
