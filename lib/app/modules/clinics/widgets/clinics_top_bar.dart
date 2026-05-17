import 'package:flutter/material.dart';

class ClinicsTopBar extends StatelessWidget {
  const ClinicsTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFE7F4FB),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.person, color: Color(0xFF2F6EA9)),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Clinical Sanctuary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2F6EA9),
              ),
            ),
          ),
          const Icon(Icons.notifications_none_rounded,
              color: Color(0xFF2F6EA9), size: 28),
        ],
      ),
    );
  }
}