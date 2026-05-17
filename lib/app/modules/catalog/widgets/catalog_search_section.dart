import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/catalog_controller.dart';
import 'filter_bottom_sheet.dart';
import 'suggestions_section.dart';

class CatalogSearchSection extends StatelessWidget {
  const CatalogSearchSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CatalogController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// SEARCH
        Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 14),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: Row(
            children: [

              const Icon(
                Icons.search,
                color: Color(0xFF6B7280),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: TextField(
                  controller: controller.searchController,

                  decoration: const InputDecoration(
                    hintText: 'Search for bionic limbs......',
                    border: InputBorder.none,
                  ),
                ),
              ),

              GestureDetector(
                onTap: () {
                  Get.bottomSheet(
                    const FilterBottomSheet(),
                    backgroundColor: Colors.transparent,
                    isScrollControlled: true,
                  );
                },

                child: const Icon(
                  Icons.tune_rounded,
                  color: Color(0xFF7EA6C6),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        /// FILTERS
        Obx(
          () => SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child: Row(
              children: List.generate(
                controller.filters.length,
                (index) {

                  final selected =
                      controller.selectedFilterIndex.value == index;

                  return Padding(
                    padding: const EdgeInsets.only(right: 10),

                    child: GestureDetector(
                      onTap: () {
                        controller.selectFilter(index);
                      },

                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),

                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),

                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFFEAF5FC)
                              : Colors.white,

                          borderRadius: BorderRadius.circular(20),

                          border: Border.all(
                            color: selected
                                ? const Color(0xFF67B7E8)
                                : const Color(0xFFE5E7EB),
                          ),
                        ),

                        child: Text(
                          controller.filters[index],

                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,

                            color: selected
                                ? const Color(0xFF2F6EA9)
                                : const Color(0xFF6B7280),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        const SuggestionsSection(),
      ],
    );
  }
}