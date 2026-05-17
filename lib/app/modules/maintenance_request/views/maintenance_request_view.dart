import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import '../controllers/maintenance_request_controller.dart';
import '../widgets/issue_text_box.dart';
import '../widgets/maintenance_top_bar.dart';
import '../widgets/notification_card.dart';
import '../widgets/primary_gradient_button.dart';
import '../widgets/quick_select_chip.dart';
import '../widgets/urgent_support_card.dart';

class MaintenanceRequestView extends GetView<MaintenanceRequestController> {
  const MaintenanceRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 250, 252),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const MaintenanceTopBar(),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Maintenance',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111827),
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Transform.translate(
                      offset: const Offset(0, -8),
                      child: NotificationCard(
                        iconBg: const Color(0xFFEAF7FC),
                        iconColor: const Color(0xFF5DA7D3),
                        label: 'Motivation',
                        title: 'You are stronger than any challenge',
                        onClose: () {},
                      ),
                    ),

                    const SizedBox(height: 10),

                    NotificationCard(
                      iconBg: const Color(0xFFF6E8DF),
                      iconColor: const Color(0xFFB86A2B),
                      label: 'Today’s Achievement',
                      title: 'Your steps today are tomorrow\'s success',
                      onClose: () {},
                    ),

                    const SizedBox(height: 14),

                    IssueTextBox(controller: controller.issueController),

                    const SizedBox(height: 20),

                    const Text(
                      'QUICK SELECT',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        color: Color(0xFF3F78A8),
                      ),
                    ),

                    const SizedBox(height: 14),

                    Obx(
                      () => Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: List.generate(
                          controller.quickOptions.length,
                          (index) => QuickSelectChip(
                            text: controller.quickOptions[index],
                            selected: controller.selectedChipIndex.value == index,
                            onTap: () => controller.selectChip(index),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    const UrgentSupportCard(),

                    const SizedBox(height: 18),

                    PrimaryGradientButton(
                      text: 'Next',
                      onTap: controller.onNext,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}