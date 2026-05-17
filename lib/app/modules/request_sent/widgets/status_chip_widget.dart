import 'package:flutter/material.dart';

class StatusChipWidget extends StatelessWidget {
  const StatusChipWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFDDE8F8),
        borderRadius: BorderRadius.circular(999),
      ),
      child: const Text(
        'WAITING FOR APPROVAL',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.8,
          color: Color(0xFF6E7F99),
        ),
      ),
    );
  }
}