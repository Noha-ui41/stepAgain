import 'package:flutter/material.dart';

class TicketChip extends StatelessWidget {
  final String ticketId;

  const TicketChip({
    super.key,
    required this.ticketId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFDDE8F8),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.confirmation_number_outlined,
            size: 14,
            color:  Color(0xFF6E7F99),
          ),
          const SizedBox(width: 6),
          Text(
            'Ticket $ticketId',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
              color:  Color(0xFF6E7F99),
            ),
          ),
        ],
      ),
    );
  }
}