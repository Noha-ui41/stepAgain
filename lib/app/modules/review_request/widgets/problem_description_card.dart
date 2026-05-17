import 'package:flutter/material.dart';

class ProblemDescriptionCard extends StatelessWidget {
  final String description;

  const ProblemDescriptionCard({
    super.key,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Text(
        '"$description"',
        style: const TextStyle(
          fontSize: 14,
          height: 1.55,
          color: Color(0xFF5B6472),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}