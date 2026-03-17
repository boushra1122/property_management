// features/chat/presentation/views/widgets/chatviewbody.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/chat/presentation/views/widgets/itemchat.dart';
import 'package:property_management/features/chat/presentation/views/widgets/stories.dart';
import 'package:property_management/features/chat/presentation/manager/cubit/chat_cubit.dart';

class Chatviewbody extends StatefulWidget {
  const Chatviewbody({super.key});

  @override
  State<Chatviewbody> createState() => _ChatviewbodyState();
}

class _ChatviewbodyState extends State<Chatviewbody> {
  @override
  void initState() {
    super.initState();
    
    final chatCubit = context.read<ChatCubit>();
    chatCubit.fetchUserChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            final chatCubit = context.read<ChatCubit>();

            if (state is GetChatLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is GetChatFailure) {
              return Center(child: Text(state.errMessage ));
            }

            final chats = chatCubit.chats;

            if (chats == null || chats.isEmpty) {
              return const Center(child: Text("No chats available"));
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 32.h),
                
                Stories(chats: chats),

                SizedBox(height: 17.h),

                Text(
                  "Chats:",
                  style: TextStyleHelper.instance.title22BoldInter.copyWith(
                    color: appTheme.colorFF4D6A,
                  ),
                ),

                SizedBox(height: 8.h),
                Expanded(
                  child: ListView.builder(
                    itemCount: chats.length,
                    itemBuilder: (context, index) {
                      final chat = chats[index];
                      return Itemchat(
                        chatDeletId: chat.id?? 0,
                        chatId: chat.office?.id,
                        officeName: chat.office?.name ?? "",
                        officeImage: chat.office?.image ?? "",
                        lastMessage: chat.lastMessage ?? "",
                        updatedAt: chat.updatedAt ?? "", 
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
