import 'package:flutter/material.dart';

class OrderStatusWidget extends StatelessWidget {
  const OrderStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFFEFE9DD),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Icon(Icons.check_circle, color: Color(0xFF8FAF8F),),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Ready To Send", style:TextStyle(fontWeight: FontWeight.bold), ),
                Text('Once you click "Order Now" , your \nrequest will be confirmed and sent\nto the selected pharmacy to start\nprocessing')
              ],
              
            )
          ),
        ],
      ),
    );
  }
}