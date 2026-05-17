import 'package:flutter/material.dart';

class CommunityHeader extends StatelessWidget {
  const CommunityHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFDDF0F8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.person,
              size: 22,
              color: Color(0xFF3B82C4),
            ),
          ),
        SizedBox(width: 10),

        Expanded(
          child: Text(
            "Sanctuary Community",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3B82C4),
            ),
          ),
        ),

        Icon(Icons.notifications_none),
      ],
    );
  }
}