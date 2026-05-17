import 'package:flutter/material.dart';

class PageHeaderWidget extends StatelessWidget {
  const PageHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Exercise Gallery',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Precision movements designed for\nyour specific prosthetic configuration.',
          style: TextStyle(
            fontSize: 17,
            height: 1.45,
            color: Color(0xFF4B5563),
          ),
        ),
      ],
    );
  }
}