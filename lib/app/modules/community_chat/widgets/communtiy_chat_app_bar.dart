import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommunityChatAppBar extends StatelessWidget {
  const CommunityChatAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(8, 14, 14, 14),
      decoration: const BoxDecoration(
        color: Color(0xFFEAF6FB),
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFD7E8F4),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [

          /// Arrow
          InkWell(
            onTap: () => Get.back(),
            borderRadius: BorderRadius.circular(50),
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(
                Icons.arrow_back,
                size: 24,
                color: Color(0xFF2F6EA9),
              ),
            ),
          ),

          const SizedBox(width: 8),

          /// Title
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  'Community Group Chat',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  '12 Active Members',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3B82C4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}