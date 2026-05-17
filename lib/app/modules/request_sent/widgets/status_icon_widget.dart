import 'package:flutter/material.dart';

class StatusIconWidget extends StatelessWidget {
  const StatusIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 78,
      height: 78,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [
                  Color(0xFF2F6EA9),
                  Color(0xFF67B7E8),
                  Color(0xFF4FB3F6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF67B7E8).withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.check_circle,
          color: Colors.white,
          size: 38,
        ),
      ),
    );
  }
}