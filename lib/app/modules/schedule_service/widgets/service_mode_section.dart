import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/schedule_service_controller.dart';
import 'service_mode_card.dart';

class ServiceModeSection extends StatelessWidget {
  const ServiceModeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScheduleServiceController>();

    return Obx(() {
      final selectedIndex = controller.selectedServiceModeIndex.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SELECT SERVICE MODE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              ServiceModeCard(
                title: controller.serviceModes[0].title,
                iconName: controller.serviceModes[0].iconName,
                selected: selectedIndex == 0,
                onTap: () => controller.selectServiceMode(0),
              ),
              const SizedBox(width: 12),
              ServiceModeCard(
                title: controller.serviceModes[1].title,
                iconName: controller.serviceModes[1].iconName,
                selected: selectedIndex == 1,
                onTap: () => controller.selectServiceMode(1),
              ),
            ],
          ),
        ],
      );
    });
  }
}