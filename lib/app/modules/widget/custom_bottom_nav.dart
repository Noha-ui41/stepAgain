import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/routes/app_routes.dart';

class CustomBottomNav extends StatefulWidget {
  const CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int currentIndex = 0;

  final List<IconData> icons = [
    Icons.home,
    Icons.location_on,
    Icons.build,
    Icons.shopping_bag,
    Icons.person,
  ];

  final List<String> labels = [
    "HOME",
    "CLINICS",
    "MAINTENANCE",
    "ORDERS",
    "PROFILE",
  ];

  // الصفحات
  final List<String> routes = [
    Routes.home,
    Routes.medicalCenterProfile,
    Routes.maintenanceRequest,
    Routes.orderconfirmation,
    Routes.profile,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(icons.length, (index) {
          bool isSelected = currentIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                currentIndex = index;
              });

              // فتح الصفحة
              Get.offNamed(routes[index]);
            },

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icons[index],
                  color: isSelected
                      ? const Color(0xFF3B82C4)
                      : Colors.grey,
                ),

                const SizedBox(height: 4),

                Text(
                  labels[index],
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? const Color(0xFF3B82C4)
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}