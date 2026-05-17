import 'package:flutter/material.dart';

class ChooseCenterHeader extends StatelessWidget {
  const ChooseCenterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'MAINTENANCE SERVICES',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.6,
            color: Color(0xFF6BAED2),
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Choose Center',
          style: TextStyle(
            fontSize: 34,
            height: 1.0,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Select a specialized facility for your\ndevice maintenance. We\'ve highlighted\ncenters that match your history and\ncurrent location.',
          style: TextStyle(
            fontSize: 14,
            height: 1.45,
            color: Color(0xFF5B6472),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}