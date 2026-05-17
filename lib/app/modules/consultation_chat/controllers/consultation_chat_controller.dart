import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/chat_message_model.dart';

class ConsultationChatController extends GetxController {
  final messageController = TextEditingController();
  final scrollController = ScrollController();

  final messages = <ChatMessageModel>[
    ChatMessageModel(
      message:
          'Welcome. We have received your consultation request. Could you please describe your issue in detail so we can assist you?',
      time: '09:12 AM',
      isMe: false,
    ),
    ChatMessageModel(
      message:
          'Hello. I am feeling excessive pressure in the knee area of my current prosthetic, especially when walking long distances. I need a review of the measurements.',
      time: '09:15 AM',
      isMe: true,
    ),
  ].obs;

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    messages.add(
      ChatMessageModel(
        message: text,
        time: _formatTime(DateTime.now()),
        isMe: true,
      ),
    );

    messageController.clear();
    update();
    _scrollToBottom();
  }

  String _formatTime(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;
      scrollController.animateTo(
        scrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}