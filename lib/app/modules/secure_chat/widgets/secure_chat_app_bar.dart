import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecureChatAppBar extends StatelessWidget {
  const SecureChatAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back,
            color: Color(0xFF2F6EA9),
            size: 22,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Clinical Consultation',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2F6EA9),
          ),
        ),
      ],
    );
  }
}