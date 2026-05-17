import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/clinics_controller.dart';

class ClinicsFiltersRow extends StatelessWidget {
  const ClinicsFiltersRow({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ClinicsController>();

    return Obx(
      () => Row(
        children: List.generate(controller.filters.length, (index) {
          final isSelected = controller.selectedFilter.value == index;

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => controller.setFilter(index),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF67B7E8)
                      : const Color(0xFFF3F8FC),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF67B7E8)
                        : const Color(0xFFE5E7EB),
                  ),
                ),
                child: Text(
                  controller.filters[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF6B7280),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}