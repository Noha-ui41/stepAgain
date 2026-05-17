import 'package:flutter/material.dart';

class MilestoneCard extends StatelessWidget {
  const MilestoneCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              CircleAvatar(
                backgroundColor: Color(0xFFEAF5Fc),
                child: Icon(Icons.star_outline_rounded, color: const Color(0xFF3B82C4)),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Community Milestone",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Yesterday",
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              )
            ],
          ),

          SizedBox(height: 10),

          Container(
            
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(0xFFF3F3F3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text("New Connection!" , style: TextStyle(fontWeight: FontWeight.bold , color: Color(0xFF3B82C4)),),
                Text(
                  "15 new patients joined the Sanctuary \nCommunity this week. Welcome home, \neveryone",
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 4),
              Text("42"),
            ],
          )
        ],
      ),
    );
  }
}