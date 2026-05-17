import 'package:flutter/material.dart';

class SmallNoteText extends StatelessWidget {
  const SmallNoteText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'YOU CAN CANCEL OR RESCHEDULE UP TO 24H BEFORE THE VISIT',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Color(0xFF6B7280),
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}