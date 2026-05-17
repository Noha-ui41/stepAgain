import 'package:flutter/material.dart';

class UploadIssueHeader extends StatelessWidget {
  const UploadIssueHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Visual\nDocumentation',
          style: TextStyle(
            fontSize: 34,
            height: 0.96,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Please capture the prosthetic alignment\nor any visible component fatigue. High-\nresolution media helps our clinical team\nevaluate your device status accurately.',
          style: TextStyle(
            fontSize: 14,
            height: 1.55,
            color: Color(0xFF5B6472),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}