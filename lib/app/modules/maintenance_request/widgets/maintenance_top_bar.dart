import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MaintenanceTopBar extends StatelessWidget {
  const MaintenanceTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: Color(0xFFF4F7FB),
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFD9E6F2),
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
                Icons.menu,
                size: 24,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              'Prosthetic Care',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
          ),
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFDDEEF4),
            child: Icon(
              Icons.person,
              size: 20,
              color: Color(0xFF6AA7C8),
            ),
          ),
        ],
      ),
    );
  }
}