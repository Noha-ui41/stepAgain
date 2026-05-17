import 'package:flutter/material.dart';

class AddressWidget extends StatelessWidget {
  const AddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: const [
          Icon(Icons.map, size: 60, color: Colors.grey),
          SizedBox(height: 10),
          Text("King Fahd St, Al Majd Tower"),
          Text("Floor 12"),
        ],
      ),
    );
  }
}