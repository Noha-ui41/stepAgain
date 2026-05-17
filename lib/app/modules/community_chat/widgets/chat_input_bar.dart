import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/community_chat_controller.dart';

class ChatInputBar extends GetView<CommunityChatController> {
  const ChatInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE6EEF5), width: 1),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.add, size: 30, color: Color(0xFF4B5563)),
          const SizedBox(width: 10),
          const Icon(Icons.image_outlined, size: 26, color: Color(0xFF4B5563)),
          const SizedBox(width: 10),
          const Icon(Icons.attach_file_rounded, size: 26, color: Color(0xFF4B5563)),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF7FC),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFD2E7F3)),
              ),
              child: Center(
                child: TextField(
                  controller: controller.messageController,
                  decoration: const InputDecoration(
                    hintText: 'Type a message...',
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: controller.sendMessage,
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFF67B7E8),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF67B7E8).withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}