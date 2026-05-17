import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/catalog_controller.dart';

class SuggestionsSection extends StatelessWidget {
  const SuggestionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CatalogController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          'AI SUGGESTIONS:',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: Color(0xFF9CA3AF),
            letterSpacing: 1,
          ),
        ),

        const SizedBox(height: 12),

        Obx(
          () => Wrap(
            spacing: 10,
            runSpacing: 10,

            children: List.generate(
              controller.suggestions.length,
              (index) {

                final selected =
                    controller.selectedSuggestionIndex.value == index;

                return GestureDetector(
                  onTap: () {
                    controller.selectSuggestion(index);
                  },

                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 9,
                    ),

                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFFD9EEF9)
                          : const Color(0xFFEAF5FC),

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      controller.suggestions[index],

                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,

                        color: selected
                            ? const Color(0xFF2F6EA9)
                            : const Color(0xFF7EA6C6),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}