import 'package:flutter/material.dart';

class PageHeaderWidget extends StatelessWidget {
  const PageHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'NEW BOOKING',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
            color: Color(0xFF7EA6C6),
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Secure Chat',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Schedule a direct session with our\nspecialized prosthetic consultants.',
          style: TextStyle(
            fontSize: 16,
            height: 1.45,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}