import 'package:flutter/material.dart';

class QuickSelectChip extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const QuickSelectChip({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF1F3F6) : const Color(0xFFDFF2FB),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: selected ? const Color(0xFF5B6270) : const Color(0xFF6BAED2),
          ),
        ),
      ),
    );
  }
}