import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/track_service_controller.dart';
import 'track_timeline_step.dart';

class TrackTimelineCard extends StatelessWidget {
  const TrackTimelineCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TrackServiceController>();

    return Obx(() {
      final currentIndex = controller.currentStepIndex.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: List.generate(controller.steps.length, (index) {
            final step = controller.steps[index];
            return TrackTimelineStep(
              title: step.title,
              subtitle: step.subtitle,
              time: step.time,
              isCompleted: index < currentIndex,
              isCurrent: index == currentIndex,
              onTap: () => controller.setCurrentStep(index),
            );
          }),
        ),
      );
    });
  }
}