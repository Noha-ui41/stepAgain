import 'package:flutter/material.dart';

class IssueTextBox extends StatelessWidget {
  final TextEditingController controller;

  const IssueTextBox({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 170,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: null,
        expands: true,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Describe the issue in detail...',
          hintStyle: TextStyle(
            color: Color(0xFFC7CCD6),
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
        style: const TextStyle(
          fontSize: 16,
          height: 1.4,
          color: Color(0xFF111827),
        ),
      ),
    );
  }
}