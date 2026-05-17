import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RequestSentAppBar extends StatelessWidget {
  const RequestSentAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE7EEF5),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () => Get.back(),
            borderRadius: BorderRadius.circular(999),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(
                Icons.close_rounded,
                size: 22,
                color: Color(0xFF7EA6C6),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Prosthetic Care',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Color(0xFF111827),
              ),
            ),
          ),
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE8D8),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Icon(
              Icons.person,
              size: 18,
              color: Color(0xFF8A5C3B),
            ),
          ),
        ],
      ),
    );
  }
}