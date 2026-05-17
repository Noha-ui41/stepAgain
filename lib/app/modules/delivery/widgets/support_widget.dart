import 'package:flutter/material.dart';
import 'info_card_widget.dart';

class SupportWidget extends StatelessWidget {
  const SupportWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text("Need help?"),
          Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }
}