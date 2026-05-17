// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:step_agine/app/routes/app_routes.dart';

// class ServicesWidget extends StatelessWidget {
//   const ServicesWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [

//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text("Available Services",
//                 style: TextStyle(fontWeight: FontWeight.bold)),
//             Icon(Icons.smart_toy_outlined, color: Color.fromARGB(255, 34, 122, 56)),
//           ],
//         ),

//         SizedBox(height: 12),

//         GridView.count(
//           crossAxisCount: 3,
//           shrinkWrap: true,
//           physics: NeverScrollableScrollPhysics(),
//           children: [
//             _item("Rehab Videos", Icons.play_circle_outline),
//             _item("category", Icons.category_outlined),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _item(String title, IconData icon) {
//   return GestureDetector(
//     onTap: () {

//       if (title == "Pharmacy") {
//         Get.toNamed(Routes.marketplace);
//       }

//     },

//     child: Container(
//       margin: const EdgeInsets.all(6),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon ,  color: Color(0xFF3B82C4)),
//           const SizedBox(height: 6),
//           Text(title),
//         ],
//       ),
//     ),
//   );
// }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/routes/app_routes.dart';

class ServicesWidget extends StatelessWidget {
  const ServicesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// Title
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Available Services",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

          ],
        ),

        const SizedBox(height: 12),

        /// Grid
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1,

          children: [

            /// Rehab Videos
            _item(
              "Rehab Videos",
              Icons.play_circle_outline,
              Routes.rehabVideo,
            ),

            /// Category
            _item(
              "Category",
              Icons.category_outlined,
              Routes.category,
            ),


          ],
        ),
      ],
    );
  }

  /// Item Widget
  Widget _item(
    String title,
    IconData icon,
    String route,
  ) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(route);
      },

      child: Container(
        margin: const EdgeInsets.all(6),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),

          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              size: 30,
              color: const Color(0xFF3B82C4),
            ),

            const SizedBox(height: 8),

            Text(
              title,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}