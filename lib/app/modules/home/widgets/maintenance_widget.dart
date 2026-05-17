import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:step_agine/app/routes/app_routes.dart';

class MaintenanceWidget extends StatelessWidget {
  const MaintenanceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.settings, color: Colors.white),
          SizedBox(height: 10),

          Text(
            "Prosthetic \nMaintenance",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            "Schedule a technical check-up or request \ncomponent replacements.",
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),

          SizedBox(height: 12),

          InkWell(
            onTap: () {
              Get.toNamed(Routes.maintenanceRequest);
            },
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color:  Color(0xFF67B7E8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "Maintenance Request",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}