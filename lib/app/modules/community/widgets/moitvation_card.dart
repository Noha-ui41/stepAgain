import 'package:flutter/material.dart';

class MotivationCard extends StatelessWidget {
  const MotivationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                Color(0xFF2F6EA9),
                Color(0xFF67B7E8),
                Color(0xFF4FB3F6),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("DAILY MOTIVATION",
                  style: TextStyle(color: Colors.white70, fontSize: 12)),

              SizedBox(height: 8),

              Text(
                "Stay strong, you are\nnot alone.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 10),

        /// dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _dot(true),
            SizedBox(width: 6),
            _dot(false),
          ],
        )
      ],
    );
  }

  Widget _dot(bool active) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? Color(0xFF3B82C4) : Colors.grey[300],
        shape: BoxShape.circle,
      ),
    );
  }
}