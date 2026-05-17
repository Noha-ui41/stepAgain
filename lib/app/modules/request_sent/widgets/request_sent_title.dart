import 'package:flutter/material.dart';

class RequestSentTitle extends StatelessWidget {
  const RequestSentTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'Your request has\nbeen sent',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 34,
            height: 1.02,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Our clinical team is reviewing your\nprosthetic maintenance schedule. We\'ll\nnotify you as soon as it\'s confirmed.',
          textAlign: TextAlign.center,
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