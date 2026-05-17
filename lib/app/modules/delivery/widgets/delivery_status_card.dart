import 'package:flutter/material.dart';

class DeliveryStatusCard extends StatelessWidget {
  const DeliveryStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// title + chip
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("CURRENT STATUS", style: TextStyle(color: Colors.grey)),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.purple.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text("Arriving Soon"),
              )
            ],
          ),

          const SizedBox(height: 8),

          const Text(
            "Out for Delivery",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          /// info boxes
          Row(
            children: [

              Expanded(child: _box("Estimated Arrival Time", "2:30 PM")),
              const SizedBox(width: 10),
              Expanded(child: _box("Stops Away", "3 Stops")),
            ],
          ),

          const SizedBox(height: 12),

          /// progress
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Route Progress"),
              Text("85% Complete"),
            ],
          ),

          const SizedBox(height: 6),

          LinearProgressIndicator(
            value: 0.85,
            minHeight: 6,
            backgroundColor: Colors.grey.shade300,
            color: const Color(0xFF8FAF8F),
          ),

          const SizedBox(height: 14),

          /// buttons
          Row(
            children: [

              Expanded(
                child: Container(
                  height: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8FAF8F), Color(0xFFD8CFA5)],
                    ),
                  ),
                  child: const Center(
                    child: Text("Call Courier", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Container(
                height: 45,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.grey.shade200,
                ),
                child: const Icon(Icons.chat),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _box(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}