import 'package:flutter/material.dart';

class ExerciseVideoCard extends StatelessWidget {
  final String image;
  final String title;
  final String badge;
  final String duration;
  final VoidCallback? onTap;

  const ExerciseVideoCard({
    super.key,
    required this.image,
    required this.title,
    required this.badge,
    required this.duration,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Image.network(
              image,
              width: double.infinity,
              height: 210,
              fit: BoxFit.cover,
            ),
            Container(
              width: double.infinity,
              height: 210,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.08),
                    Colors.black.withOpacity(0.56),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7CBCE2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          badge,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(Icons.schedule_outlined, color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            duration,
                            style: const TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
            Positioned.fill(
  child: Center(
    child: Container(
      width: 78,
      height: 78,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        gradient: const LinearGradient(
          colors: [
            Color(0xAAFFFFFF),
            Color(0x66FFFFFF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        border: Border.all(
          color: Colors.white.withOpacity(0.35),
          width: 1.5,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Center(
        child: Container(
          width: 54,
          height: 54,

          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),

          child: const Icon(
            Icons.play_arrow_rounded,
            color: Colors.grey,
            size: 34,
          ),
        ),
      ),
    ),
  ),
)
          ],
        ),
      ),
    );
  }
}