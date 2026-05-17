// import 'package:flutter/material.dart';

// class WeatherWidget extends StatelessWidget {
//   const WeatherWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF7F7F7),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Row(
//         children: [

//           /// أيقونة
//           const Icon(Icons.wb_sunny, color: Colors.grey),

//           const SizedBox(width: 10),

//           /// النص
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: const [
//               Text("Clear Conditions",
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               Text(
//                 "Optimal for delivery",
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'info_card_widget.dart';

class WeatherWidget extends StatelessWidget {
  const WeatherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Row(
        children: [

          Icon(Icons.wb_sunny, color: Colors.grey.shade600),

          const SizedBox(width: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Clear Conditions"),
              Text(
                "Optimal for delivery",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}