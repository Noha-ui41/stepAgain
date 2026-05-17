import 'package:flutter/material.dart';
import 'package:get/get.dart';


class BackHomeButton extends StatelessWidget {
  const BackHomeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFF8FAF8F), Color(0xFFD8CFA5)],
        ),
      ),
      child: InkWell(
        onTap: (){
          Get.toNamed('/home');
        },
        child: const Center(
          child: Text(
            "Back Home",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}