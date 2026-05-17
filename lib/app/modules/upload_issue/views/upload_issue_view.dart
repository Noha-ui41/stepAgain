import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/upload_issue_controller.dart';
import '../widgets/attached_media_section.dart';
import '../widgets/bottom_actions_row.dart';
import '../widgets/upload_issue_app_bar.dart';
import '../widgets/upload_issue_header.dart';
import '../widgets/upload_media_action_card.dart';

class UploadIssueView extends GetView<UploadIssueController> {
  const UploadIssueView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC9C9C9),
      body: SafeArea(
        child: Center(
          child: Container(
            color: const Color(0xFFF5F7FA),
            child: Column(
              children: [
                const UploadIssueAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const UploadIssueHeader(),
                          const SizedBox(height: 40),
                          Obx(
                            () => Column(
                              children: [
                                UploadMediaActionCard(
                                  title: controller.mediaActions[0].title,
                                  subtitle: controller.mediaActions[0].subtitle,
                                  icon: controller.mediaActions[0].icon,
                                  iconBackground:
                                      controller.mediaActions[0].iconBackground,
                                  iconColor: controller.mediaActions[0].iconColor,
                                  onTap: controller.addVideo,
                                ),
                                const SizedBox(height: 12),
                                UploadMediaActionCard(
                                  title: controller.mediaActions[1].title,
                                  subtitle: controller.mediaActions[1].subtitle,
                                  icon: controller.mediaActions[1].icon,
                                  iconBackground:
                                      controller.mediaActions[1].iconBackground,
                                  iconColor: controller.mediaActions[1].iconColor,
                                  onTap: controller.addPhoto,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          const AttachedMediaSection(),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                  child: BottomActionsRow(
                    onCancel: () => Get.back(),
                    onNext: controller.onNext,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}