import 'package:flutter/material.dart';

class DiagnosticChip extends StatelessWidget {
  const DiagnosticChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFEAF5FC),
          borderRadius: BorderRadius.circular(999),
        ),
        child: const Text(
          'DIAGNOSTIC RESULT',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
            color: Color(0xFF7EA6C6),
          ),
        ),
      ),
    );
  }
}