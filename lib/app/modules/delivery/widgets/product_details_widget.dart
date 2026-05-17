import 'package:flutter/material.dart';

class ProductDetailsWidget extends StatelessWidget {
  const ProductDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset("assets/images/order2.jpeg", height: 180, fit: BoxFit.cover),
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [

                Text("PRODUCT DETAILS", style: TextStyle(color: Colors.grey)),

                SizedBox(height: 6),

                Text("Smart Glucose Monitor",
                    style: TextStyle(fontWeight: FontWeight.bold)),

                SizedBox(height: 4),

                Text("Order ID: #AB-99201-X"),

                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Shipping Service"),
                    Text("Aether Express"),
                  ],
                ),

                SizedBox(height: 6),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Signature"),
                    Text("Required"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}