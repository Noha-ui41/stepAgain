import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/routes/app_routes.dart';

class CommunityWidget extends StatelessWidget {
  const CommunityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 214, 238, 250), 
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// العنوان
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Community of Hope",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.community);
                },
                child: Text(
                "View All",
                style: TextStyle(
                  color: Color(0xFF3B82C4),
                  fontWeight: FontWeight.w500,
                ),
              ),
              ),
            ],
          ),

          SizedBox(height: 12),

          /// الكارت
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// user info
                Row(
                  children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                  color: const Color(0xFFDDF0F8),
                  borderRadius: BorderRadius.circular(12),
                    ),
                  child: const Icon(
                  Icons.person,
                  size: 22,
                  color: Color(0xFF3B82C4),
                    ),
                ),
                    SizedBox(width: 10),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Samer Al-Ahmed",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "2 hours ago",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 10),

                /// النص
                Text(
                  "I completed my first 1000 steps today \nwith the new limb! The feeling is indescribable...",
                ),

                SizedBox(height: 10),

                /// reactions
                Row(
                  children: [
                    Icon(Icons.favorite_border, size: 18),
                    SizedBox(width: 4),
                    Text("24"),
                    SizedBox(width: 16),
                    Icon(Icons.chat_bubble_outline, size: 18),
                    SizedBox(width: 4),
                    Text("12"),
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