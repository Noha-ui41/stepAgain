import 'package:flutter/material.dart';

class TrackTimelineStep extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final bool isCompleted;
  final bool isCurrent;
  final VoidCallback onTap;

  const TrackTimelineStep({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isCompleted,
    required this.isCurrent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color markerColor = isCurrent
        ? const Color(0xFF2F6EA9)
        : isCompleted
            ? const Color(0xFF67B7E8)
            : const Color(0xFFE5E7EB);

    final Color titleColor =
        isCurrent ? const Color(0xFF2F6EA9) : const Color(0xFF374151);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 34,
              child: Column(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: markerColor,
                      shape: BoxShape.circle,
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: const Color(0xFF2F6EA9).withValues(alpha: 0.22),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [],
                    ),
                    child: Icon(
                      isCompleted
                          ? Icons.check_rounded
                          : isCurrent
                              ? Icons.radio_button_checked_rounded
                              : Icons.person_outline,
                      color: Colors.white,
                      size: isCompleted ? 16 : 14,
                    ),
                  ),
                  if (!isCurrent)
                    Container(
                      width: 2,
                      height: 44,
                      margin: const EdgeInsets.only(top: 2),
                      color: const Color(0xFFE5E7EB),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  if (time.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                        color: isCurrent
                            ? const Color(0xFF6E7F99)
                            : const Color(0xFF9CA3AF),
                      ),
                    ),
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