import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/review_request_controller.dart';
import '../widgets/action_buttons_row.dart';
import '../widgets/problem_description_card.dart';
import '../widgets/request_title_widget.dart';
import '../widgets/review_request_app_bar.dart';
import '../widgets/scheduled_slot_card.dart';
import '../widgets/selected_center_card.dart';
import '../widgets/uploaded_docs_section.dart';
import '../widgets/section_label.dart';

class ReviewRequestView extends GetView<ReviewRequestController> {
  const ReviewRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const ReviewRequestAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const RequestTitleWidget(),
                        const SizedBox(height: 22),
                        const SectionLabel(
                          text: 'PROBLEM DESCRIPTION',
                          icon: Icons.description_outlined,
                        ),
                        const SizedBox(height: 12),
                        const ProblemDescriptionCard(
                          description:
                              'Since Tuesday, the pneumatic knee\njoint feels slightly loose during th\nswing phase. There is an audible\nclicking sound when transitioning\nfrom heel-strike to mid-stance. No\nvisible cracks, but the dampening\nfeels inconsistent compared to last\nmonth\'s alignment.',
                        ),
                        const SizedBox(height: 18),
                        const UploadedDocsSection(),
                        const SizedBox(height: 18),
                        SelectedCenterCard(
                          center: controller.selectedCenter, 
                          onChange: controller.changeCenter,
                          ),
                        const SizedBox(height: 18),
                        ScheduledSlotCard(
                          day: controller.scheduledDay,
                          date: controller.scheduledDate,
                          time: controller.scheduledTime,
                          period: controller.scheduledPeriod,
                        ),
                        const SizedBox(height: 18),
                        ActionButtonsRow(
                          onSaveDraft: controller.saveDraft,
                          onSubmit: controller.submitRequest,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}