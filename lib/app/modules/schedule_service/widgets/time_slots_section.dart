import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/schedule_service_controller.dart';
import 'time_slot_button.dart';

class TimeSlotsSection extends StatelessWidget {
  const TimeSlotsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScheduleServiceController>();

    return Obx(() {
      final selectedTimeSlotIndex = controller.selectedTimeSlotIndex.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AVAILABLE TIME SLOTS',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            itemCount: controller.timeSlots.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 10,
              childAspectRatio: 2.0,
            ),
            itemBuilder: (context, index) {
              final slot = controller.timeSlots[index];

              return TimeSlotButton(
                text: slot.time,
                selected: selectedTimeSlotIndex == index,
                disabled: slot.disabled,
                onTap: () => controller.selectTimeSlot(index),
              );
            },
          ),
        ],
      );
    });
  }
}