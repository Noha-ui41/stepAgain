import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/consultation_chat/widgets/chat_data_chip.dart';
import '../controllers/consultation_chat_controller.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/consultation_chat_app_bar.dart';
import '../widgets/incoming_message_bubble.dart';
import '../widgets/outgoing_message_bubble.dart';

class ConsultationChatView extends GetView<ConsultationChatController> {
  const ConsultationChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            const ConsultationChatAppBar(),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  controller: controller.scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                  itemCount: controller.messages.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return const ChatDateChip(text: 'TODAY, OCT 24');
                    }

                    final msg = controller.messages[index - 1];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: msg.isMe
                          ? OutgoingMessageBubble(
                              message: msg.message,
                              time: msg.time,
                            )
                          : IncomingMessageBubble(
                              message: msg.message,
                              time: msg.time,
                            ),
                    );
                  },
                ),
              ),
            ),
            const ChatInputBar(),
          ],
        ),
      ),
    );
  }
}