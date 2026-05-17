import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/community_chat/models/chat_message_model.dart';

class CommunityChatController extends GetxController {
  final selectedNavIndex = 0.obs;
  final messageController = TextEditingController();

  final messages = <ChatMessageModel>[
    ChatMessageModel(
      sender: 'Ahmed K.',
      message: 'Morning everyone! Just a reminder to do your stretching. It really helped my fit today!',
      time: '08:45 AM',
      avatarUrl: null,
    ),
    ChatMessageModel(
      sender: 'Sarah J.',
      message: 'Thanks Ahmed! Which specific stretches do you find most helpful?',
      time: '08:52 AM',
      avatarUrl: null,
    ),
    ChatMessageModel(
      sender: 'Clinical Team',
      message: 'We\'ve posted a guide to morning stretches in the Resources tab!',
      time: '09:10 AM',
      isSystem: true,
      avatarUrl: null,
    ),
    ChatMessageModel(
      sender: 'Me',
      message: 'Just checked it out, very helpful. Thank you!',
      time: '09:15 AM',
      isMe: true,
    ),
  ].obs;

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    messages.add(
      ChatMessageModel(
        sender: 'Me',
        message: text,
        time: _nowTime(),
        isMe: true,
      ),
    );

    messageController.clear();
    update();
  }

  String _nowTime() {
    final now = DateTime.now();
    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}