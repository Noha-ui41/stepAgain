import 'package:flutter/material.dart';

class AnalysisIntro extends StatelessWidget {
  const AnalysisIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'This may require\ntechnician visit',
          style: TextStyle(
            fontSize: 34,
            height: 1.0,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Our AI analysis has detected a\nmechanical variance in the joint\nactuator that exceeds standard\ncalibration thresholds. A physical\ninspection is recommended for\ncontinued safety.',
          style: TextStyle(
            fontSize: 14,
            height: 1.45,
            color: Color(0xFF5B6472),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}