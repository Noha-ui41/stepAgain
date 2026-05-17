import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/community/widgets/moitvation_card.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import 'package:step_agine/app/routes/app_routes.dart';
import '../widgets/community_header.dart';
import '../widgets/post_card.dart';
import '../widgets/milestone_card.dart';

class CommunityView extends GetView {
  const CommunityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6F8),

      body: SafeArea(
        
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              CommunityHeader(),
              SizedBox(height: 16),

              MotivationCard(),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Community Feed",
                  style: TextStyle(fontWeight: FontWeight.bold)),
                  InkWell(
                    onTap: () {
                      Get.toNamed(Routes.communityChat);
                    },
                    child: Icon(Icons.chat , color: Color(0xFF3B82C4),),
                  ),
                ],
              ),

              SizedBox(height: 12),

              PostCard(
                name: "James Richardson",
                time: "2 hours ago • My Journey",
                text:
                    "Finally got the new carbon fiber socket \nfitted today. The stability is incredible \ncompared to my old one. Looking \nforward to my first long walk this \nweekend! 🦾.",
                image: "assets/images/community_photo.jpeg",
              ),

              PostCard(
                name: "Sarah Linden",
                time: "5 hours ago • Support",
                text:
                    "Does anyone have tips for phantom \npain management during cold weather? \nI've been struggling this week. Any \nadvice or just some words of \nencouragement would mean a lot.",
              ),

              MilestoneCard(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNav() ,
    );
  }
}