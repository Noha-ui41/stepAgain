import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final Widget child;
  final bool showLine;

  const InfoCard({
    super.key,
    required this.child,
    this.showLine = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),

      /// الخلفية البيضا + shadow
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Container(
        padding: const EdgeInsets.all(14),

        /// الكارت الرمادي
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(18),
        ),

        child: Row(
          children: [

            /// الخط الأخضر
            if (showLine)
              Container(
                width: 3,
                height: 40, // 👈 آمن بدل infinity
                decoration: BoxDecoration(
                  color: const Color(0xFF8FAF8F),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

            if (showLine) const SizedBox(width: 10),

            /// المحتوى
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}