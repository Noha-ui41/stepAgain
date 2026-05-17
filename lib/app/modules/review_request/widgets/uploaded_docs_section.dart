import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/review_request_controller.dart';
import 'section_label.dart';
import 'uploaded_doc_thumb.dart';

class UploadedDocsSection extends StatelessWidget {
  const UploadedDocsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ReviewRequestController>();

    return Obx(
      () {
        final selectedIndex = controller.selectedDocIndex.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionLabel(
              text: 'UPLOADED DOCUMENTATION',
              icon: Icons.photo_library_outlined,
            ),
            const SizedBox(height: 14),
            Row(
              children: List.generate(controller.uploadedDocs.length, (index) {
                final item = controller.uploadedDocs[index];

                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: item.isAddMore ? null : () => controller.selectDoc(index),
                    child: UploadedDocThumb(
                      imageAsset: item.imageAsset,
                      isAddMore: item.isAddMore,
                      selected: selectedIndex == index,
                    ),
                  ),
                );
              }),
            ),
          ],
        );
      },
    );
  }
}