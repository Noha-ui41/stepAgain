import 'package:flutter/material.dart';

class DeliveryMapWidget extends StatelessWidget {
  const DeliveryMapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage("assets/map.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}