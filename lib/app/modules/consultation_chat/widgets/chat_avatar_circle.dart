import 'package:flutter/material.dart';

class ChatAvatarCircle extends StatelessWidget {
  final double size;
  final Color color;
  final IconData icon;

  const ChatAvatarCircle({
    super.key,
    this.size = 26,
    this.color = const Color(0xFF67B7E8),
    this.icon = Icons.medical_services_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: size * 0.58,
        color: color,
      ),
    );
  }
}