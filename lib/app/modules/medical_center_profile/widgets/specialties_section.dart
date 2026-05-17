import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/routes/app_routes.dart';
import '../controllers/medical_center_profile_controller.dart';


class SpecialtiesSection extends StatelessWidget {
  const SpecialtiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MedicalCenterProfileController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Medical Specialties',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
            InkWell(
              onTap: () {
                Get.toNamed(Routes.catalog);
              },
              child: const Text(
              'View All',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF67B7E8),
              ),
            ),
            )
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 100,
          child: Obx(() {
            final selectedIndex = controller.selectedSpecialtyIndex.value;

            return ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: controller.specialties.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final item = controller.specialties[index];
                final bool selected = selectedIndex == index;

                return GestureDetector(
                  onTap: () {
                    controller.selectedSpecialtyIndex.value = index;
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 105,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: selected
                            ? const Color(0xFF67B7E8)
                            : const Color(0xFFE5E7EB),
                        width: selected ? 1.6 : 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item['icon']!,
                          style: const TextStyle(fontSize: 26),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item['title']!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.2,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? const Color(0xFF2F6EA9)
                                : const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}