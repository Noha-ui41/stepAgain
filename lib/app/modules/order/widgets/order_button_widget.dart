import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;

class OrderButtonWidget extends StatelessWidget {
  const OrderButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [

        Container(
          height: 50,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              colors: [Color(0xFF8FAF8F), Color(0xFFD8CFA5)],
            ),
          ),
          child: InkWell(
            onTap: () {
              Get.toNamed('/deliverystatus');
            },
            child: const Center(
              child: Text(
                "Order Now",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          "By clicking \"Order Now\" you agree to terms\nand Conditions",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}