
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/community_chat/widgets/communtiy_chat_app_bar.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import '../controllers/community_chat_controller.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/chat_message_bubble.dart';


class CommunityChatView extends GetView<CommunityChatController> {
  const CommunityChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 252, 253),
      body: SafeArea(
        child: Column(
          children: [
            
            CommunityChatAppBar(),
            const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFD7E8F4),
            ),

            Expanded(
              child: Obx(
                () => ListView.builder(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                  itemCount: controller.messages.length,
                  itemBuilder: (context, index) {
                    return ChatMessageBubble(
                      message: controller.messages[index],
                    );
                  },
                ),
              ),
            ),

            const ChatInputBar(),
            const CustomBottomNav(),
          ],
        ),
      ),
    );
  }
}