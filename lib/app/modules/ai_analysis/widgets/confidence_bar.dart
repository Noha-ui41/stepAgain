import 'package:flutter/material.dart';

class ConfidenceBar extends StatelessWidget {
  final int confidence;

  const ConfidenceBar({
    super.key,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    final value = (confidence / 100).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$confidence% Confidence',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF7EA6C6),
              ),
            ),
            const SizedBox(width: 12),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            minHeight: 6,
            value: value,
            backgroundColor: const Color(0xFFE5EEF5),
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF67B7E8)),
          ),
        ),
      ],
    );
  }
}