import 'package:flutter/material.dart';
import 'package:step_agine/app/modules/chosse_center/models/choose_center_model.dart';


class SuggestedCenterCard extends StatelessWidget {
  final CenterModel center;
  final VoidCallback onTap;

  const SuggestedCenterCard({
    super.key,
    required this.center,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: center.blueCard 
        ? const LinearGradient(
          colors:[
               Color(0xFF2F6EA9),
               Color(0xFF67B7E8),
               Color(0xFF4FB3F6),
            ])
            : const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.white,
                Colors.white,
                ]),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!center.blueCard) const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: center.blueCard
                                ? Colors.white.withValues(alpha: 0.18)
                                : const Color(0xFFEAF5FC),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            center.badge ?? '',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: center.blueCard
                                  ? Colors.white
                                  : const Color(0xFF7EA6C6),
                            ),
                          ),
                        ),
                        const Spacer(),
                        if (!center.blueCard && center.rating != null) ...[
                          const Icon(
                            Icons.star_rounded,
                            size: 14,
                            color: Color(0xFF2F6EA9),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            center.rating!,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF2F6EA9),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      center.title,
                      style: TextStyle(
                        fontSize: 22,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                        color: center.blueCard
                            ? Colors.white
                            : const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (center.address != null)
                      Text(
                        center.address!,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: center.blueCard
                              ? Colors.white.withValues(alpha: 0.92)
                              : const Color(0xFF6B7280),
                        ),
                      ),
                    if (center.subtitle != null)
                      Text(
                        center.subtitle!,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: center.blueCard
                              ? Colors.white.withValues(alpha: 0.92)
                              : const Color(0xFF6B7280),
                        ),
                      ),
                    const SizedBox(height: 12),
                    if (center.distance != null && center.nextSlot != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'DISTANCE',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                center.distance!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF111827),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'NEXT SLOT',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                center.nextSlot!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF8A5C3B),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    if (center.distance != null && center.nextSlot == null)
                      Row(
                        children: [
                          const Icon(
                            Icons.navigation_outlined,
                            size: 16,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            center.distance!,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: center.blueCard
                                  ? Colors.white
                                  : const Color(0xFF111827),
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 14),
                    InkWell(
                      onTap: onTap,
                      borderRadius: BorderRadius.circular(12),
                      child:Container(
  height: 44,
  alignment: Alignment.center,
  decoration: BoxDecoration(
    gradient: center.blueCard
        ? const LinearGradient(
            colors: [
              Colors.white,
              Colors.white,
            ],
          )
        : const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
            Color(0xFF2F6EA9),
            Color(0xFF67B7E8),
            Color(0xFF4FB3F6),
          ],
          
          ),
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: const Color(0xFF67B7E8).withValues(alpha: 0.25),
        blurRadius: 12,
        offset: const Offset(0, 6),
      ),
    ],
  ),
  child: Text(
    center.buttonText ?? 'Select Center',
    style: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      color: center.blueCard
          ? const Color(0xFF2F6EA9)
          : Colors.white,
    ),
  ),
)
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}