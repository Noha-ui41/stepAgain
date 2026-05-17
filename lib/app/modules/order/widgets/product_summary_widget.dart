import 'package:flutter/material.dart';

class ProductSummaryWidget extends StatelessWidget {
  const ProductSummaryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              "assets/images/order1.jpeg",
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: const [
              Expanded(
                child: Text(
                  "SmartPulse BP \nMonitor",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Text("4,500 SAR", style: TextStyle(color: Colors.green)),
            ],
          ),

          const SizedBox(height: 8),

          const Text(
            "Accurate oscillatory blood pressure \nmeasurement with heart rate detection\nand historical data logging",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}