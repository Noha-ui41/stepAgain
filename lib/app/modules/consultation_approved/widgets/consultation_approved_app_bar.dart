import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConsultationApprovedAppBar extends StatelessWidget {
  const ConsultationApprovedAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE5E7EB),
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
                Icons.arrow_back,
                size: 20,
                color: Color(0xFF67B7E8),
              ),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Clinical Consultation',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2F6EA9),
                ),
              ),
            ),
          ),
          const CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFFDCEBFA),
          ),
        ],
      ),
    );
  }
}