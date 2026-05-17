import 'package:flutter/material.dart';

class ConsultationInfoCard extends StatelessWidget {
  const ConsultationInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:  Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        children: [

          /// Doctor Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F7FB),
                  borderRadius: BorderRadius.circular(18),
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      'LEAD SPECIALIST',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF67B7E8),
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Dr. Adrian Vance',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111827),
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Senior Bionic Prosthetic Specialist',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Divider(
            color: Colors.grey.withValues(alpha:0.6),
          ),

          const SizedBox(height: 18),

          /// Info Cards
          Row(
            children: [

              Expanded(
                child: _InfoCard(
                  title: 'SCHEDULED\nTIME',
                  value: 'Today, 2:00\nPM',
                  icon: Icons.calendar_today_outlined,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _InfoCard(
                  title: 'CONSULTATION\nID',
                  value: 'NSB-8842-X',
                  icon: Icons.badge_outlined,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          /// Status Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text(
                'CLINICAL PIPELINE STATUS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.black12,
                ),
              ),

              const Text(
                'Ready to connect',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF67B7E8),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Progress Line
          Stack(
            children: [

              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 227, 230, 232),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              Container(
                height: 6,
                width: MediaQuery.of(context).size.width * 0.42,
                decoration: BoxDecoration(
                  color: const Color(0xFF67B7E8),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _InfoCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Icon(
            icon,
            size: 18,
            color: const Color(0xFF9CCFF0),
          ),

          const SizedBox(height: 14),

          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              height: 1.4,
              fontWeight: FontWeight.w700,
              color: Colors.black12,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              height: 1.3,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}