import 'package:flutter/material.dart';

class ConsultationFeeBox extends StatelessWidget {
  const ConsultationFeeBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8ECFF),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: const [
              Text(
                'Consultation Fee',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF4B5563),
                ),
              ),
              Spacer(),
              Text(
                '\$50.00',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Icon(Icons.verified, color: Color(0xFF7EA6C6), size: 16),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Your payment is secured with end-to-end\nclinical-grade encryption.',
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.35,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}