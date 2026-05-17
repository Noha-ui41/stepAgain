// import 'package:flutter/material.dart';

// class LastUpdateWidget extends StatelessWidget {
//   const LastUpdateWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF7F7F7),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [

//           /// الخط الأخضر
//           Container(
//             width: 3,
//             height: 40,
//             decoration: BoxDecoration(
//               color: Colors.green,
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),

//           const SizedBox(width: 10),

//           /// النص
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [

//                 Text(
//                   "LAST UPDATE",
//                   style: TextStyle(fontSize: 10, color: Colors.grey),
//                 ),

//                 SizedBox(height: 4),

//                 Text("Driver is 2.4 miles away from your location."),

//                 SizedBox(height: 4),

//                 Text(
//                   "10:42 AM",
//                   style: TextStyle(color: Colors.grey, fontSize: 12),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'info_card_widget.dart';

class LastUpdateWidget extends StatelessWidget {
  const LastUpdateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      showLine: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [

          Text(
            "LAST UPDATE",
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey,
              letterSpacing: 1,
            ),
          ),

          SizedBox(height: 4),

          Text(
            "Driver is 2.4 miles away from your location.",
          ),

          SizedBox(height: 4),

          Text(
            "10:42 AM",
            style: TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ],
      ),
    );
  }
}