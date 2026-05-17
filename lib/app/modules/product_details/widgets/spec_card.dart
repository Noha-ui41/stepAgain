import 'package:flutter/material.dart';

class SpecCard extends StatelessWidget {
  final String label;
  final String value;
  final String iconName;

  const SpecCard({
    super.key,
    required this.label,
    required this.value,
    required this.iconName,
  });

  IconData _iconFromName(String name) {
    switch (name) {
      case 'weight':
        return Icons.shopping_bag_outlined;
      case 'battery':
        return Icons.battery_full_rounded;
      case 'shield':
        return Icons.verified_user_outlined;
      case 'material':
        return Icons.accessibility_new_rounded;
      default:
        return Icons.widgets_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7FC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _iconFromName(iconName),
              color: const Color(0xFF7EA6C6),
              size: 20,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              letterSpacing: 0.4,
              fontWeight: FontWeight.w700,
              color: Color(0xFF9CA3AF),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }
}