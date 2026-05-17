import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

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
            "Hello, Mohamed",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF3B82C4),
            ),
          ),
        ),

        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: InkWell(
            onTap: () {
              // Handle notification tap
            },
            child: Icon(
              Icons.notifications_none,
              color: Color(0xFF3B82C4),
            ),
          ),
        )
      ],
    );
  }
}