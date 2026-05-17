import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/routes/app_routes.dart';


class MedicalCardWidget extends StatelessWidget {
  const MedicalCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Nearby Medical Centers",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                
                InkWell(
                  onTap: () {
                    Get.toNamed(Routes.clinics);
                  },
                  child: Row(
                    children:const [
                      Text("Show More", style: TextStyle(color: Color(0xFF3B82C4))),
                      SizedBox(width: 4),
                      Icon(Icons.play_arrow, size: 12, color: Color(0xFF3B82C4)),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),

        SizedBox(height: 10),

        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.local_hospital, color: Color.fromARGB(255, 250, 220, 146)),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("4.9"),
                  )
                ],
              ),
              SizedBox(height: 10),
              Text("Modern Tech Center",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Specialized Prosthetic & Orthotic Clinic"),
              SizedBox(height: 6),
              Text("2.4 miles away"),
              SizedBox(height: 10),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.secureChat);
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text("Book Appointment"),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}