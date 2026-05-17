import 'package:flutter/material.dart';
import 'confidence_bar.dart';

class AnalysisOptionCard extends StatelessWidget {
  final String title;
  final String description;
  final String iconName;
  final bool recommended;
  final int confidence;
  final bool selected;
  final VoidCallback onTap;

  const AnalysisOptionCard({
    super.key,
    required this.title,
    required this.description,
    required this.iconName,
    required this.recommended,
    required this.confidence,
    required this.selected,
    required this.onTap,
  });

  IconData _iconFromName(String name) {
    switch (name) {
      case 'sparkle':
        return Icons.auto_awesome_outlined;
      case 'technician':
        return Icons.engineering_outlined;
      case 'parts':
        return Icons.settings_outlined;
      default:
        return Icons.widgets_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? const Color(0xFF7EA6C6) : const Color(0xFFECEFF3),
            width: selected ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            if (recommended)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6BAED2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'RECOMMENDED',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.7,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            Padding(
              padding: EdgeInsets.only(top: recommended ? 18 : 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: recommended
                          ? const Color(0xFF67B7E8)
                          : const Color(0xFFF3F5F8),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: recommended
                          ? [
                              BoxShadow(
                                color: const Color(0xFF67B7E8).withValues(alpha: 0.22),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ]
                          : [],
                    ),
                    child: Icon(
                      _iconFromName(iconName),
                      color: recommended ? Colors.white : const Color(0xFF6B7280),
                      size: 22,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  if (recommended) ...[
                    const SizedBox(height: 14),
                    ConfidenceBar(confidence: confidence),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}