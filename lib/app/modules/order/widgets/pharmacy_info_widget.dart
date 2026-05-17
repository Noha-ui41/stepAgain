import 'package:flutter/material.dart';

class PharmacyInfoWidget extends StatelessWidget {
  const PharmacyInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [

          Text("SELECTED PHARMACY", style: TextStyle(color: Colors.grey)),

          SizedBox(height: 10),

          Row( 
            children: [
              Icon(Icons.medical_services_outlined , color: Color.fromARGB(255, 243, 182, 103),size: 30,),
              SizedBox(width: 10,),
              Text("Al-Shifa Specialty Pharmacy",
              style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),

          SizedBox(height: 10),

         Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Estimated Prep Time"),
                Text("24-48 Hours"),

              ],
            ),
            SizedBox(height: 6,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Availability:"),
                Text("In Stock" , style: TextStyle(color: Color(0xFF6BAA75)),)
              ],
            )
          ],
         )
        ],
      ),
    );
  }
}