import 'package:flutter/material.dart';

class ApprovalTitleWidget extends StatelessWidget {
  final String clinicName;

  const ApprovalTitleWidget({
    super.key,
    required this.clinicName,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          const Text(
            'Your consultation with',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              height: 1.08,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          Text(
            '$clinicName has',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              height: 1.08,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          const Text(
            'been approved!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              height: 1.08,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'A specialist is ready to discuss your\nprosthetic integration plan.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.45,
              color: Color(0xFF6B7280),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}