import 'package:flutter/material.dart';

class ExerciseAppBar extends StatelessWidget {
  const ExerciseAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, left: 16, right: 16),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFEF4444),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Restorative Canvas',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2F6EA9),
              ),
            ),
          ),
          const Icon(Icons.mic_none_rounded, color: Color(0xFF2F6EA9), size: 28),
        ],
      ),
    );
  }
}