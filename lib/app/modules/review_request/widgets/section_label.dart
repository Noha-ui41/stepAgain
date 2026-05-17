import 'package:flutter/material.dart';

class SectionLabel extends StatelessWidget {
  final String text;
  final IconData icon;

  const SectionLabel({
    super.key,
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: const Color(0xFF7EA6C6),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.9,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}