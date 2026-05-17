import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String name;
  final String time;
  final String text;
  final String? image;

  const PostCard({
    super.key, 
    required this.name,
    required this.time,
    required this.text,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// header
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
                  Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(time, style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              )
            ],
          ),

          SizedBox(height: 10),

          /// text
          Text(text),

          if (image != null) ...[
            SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(image!, height: 180, fit: BoxFit.cover),
            ),
          ],

          SizedBox(height: 10),

          /// actions
          Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 4),
              Text("24"),
              SizedBox(width: 16),
              Icon(Icons.chat_bubble_outline),
              SizedBox(width: 4),
              Text("8"),
              Spacer(),
              Icon(Icons.share),
            ],
          )
        ],
      ),
    );
  }
}