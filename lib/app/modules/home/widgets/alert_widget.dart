
import 'package:flutter/material.dart';

class AlertsWidget extends StatelessWidget {
  const AlertsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        /// العنوان
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Important Alerts",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              "View All",
              style: TextStyle(color: Color(0xFF3B82C4)),
            ),
          ],
        ),

        SizedBox(height: 10),

        /// الكروت
        _item(
          red: true,
          icon: Icons.medication,
          time: "10:00 AM",
          title: "Medication Time",
          subtitle: "New: Musscle pain reliever",
        ),

        _item(
          red: false,
          icon: Icons.fitness_center,
          time: "Today",
          title: "Rehab Session",
          subtitle: "Today at 4:00 PM",
        ),

        _item(
          red: false,
          icon: Icons.build_circle_outlined,
          time: "3 days",
          title: "Periodic Maintenance",
          subtitle: "Joint checkup in 3 days",
        ),
      ],
    );
  }

  /// 🔥 الكارت
  Widget _item({
    required bool red,
    required IconData icon,
    required String time,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: red ? Color(0xFFFFF1F1) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: red
            ? Border(
                left: BorderSide(color: Colors.red, width: 4),
              )
            : null,
      ),
      child: Row(
        children: [

          /// الأيقونة
          Icon(
            icon,
            color: red ? Colors.red : Color(0xFF3B82C4),
          ),

          SizedBox(width: 10),

          /// النصوص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          /// الوقت
          Text(
            time,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}