import 'package:flutter/material.dart';

class TimeSlotButton extends StatelessWidget {
  final String text;
  final bool selected;
  final bool disabled;
  final VoidCallback onTap;

  const TimeSlotButton({
    super.key,
    required this.text,
    required this.selected,
    required this.disabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: disabled ? null : onTap,
      child: Container(
        alignment: Alignment.center,
        height: 44,
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF67B7E8)
              : disabled
                  ? const Color(0xFFF8FAFC)
                  : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? const Color(0xFF2F6EA9)
                : disabled
                    ? const Color(0xFFE5E7EB)
                    : const Color(0xFFE5E7EB),
            width: selected ? 1.5 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: const Color(0xFF67B7E8).withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ]
              : [],
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: disabled
                ? const Color(0xFFD1D5DB)
                : selected
                    ? Colors.white
                    : const Color(0xFF374151),
          ),
        ),
      ),
    );
  }
}