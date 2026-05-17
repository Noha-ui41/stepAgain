import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/request_sent_controller.dart';
import '../widgets/info_box.dart';
import '../widgets/primary_gradient_button.dart';
import '../widgets/request_sent_app_bar.dart';
import '../widgets/request_sent_title.dart';
import '../widgets/secondary_text_button.dart';
import '../widgets/status_chip_widget.dart';
import '../widgets/status_icon_widget.dart';

class RequestSentView extends GetView<RequestSentController> {
  const RequestSentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const RequestSentAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 18),
                        const StatusIconWidget(),
                        const SizedBox(height: 26),
                        const StatusChipWidget(),
                        const SizedBox(height: 18),
                        const RequestSentTitle(),
                        const SizedBox(height: 28),
                        InfoBox(
                          label: 'REQUEST ID',
                          value: controller.data.requestId,
                        ),
                        const SizedBox(height: 12),
                        InfoBox(
                          label: 'ESTIMATED REVIEW',
                          value: controller.data.estimatedReview,
                        ),
                        const SizedBox(height: 28),
                        PrimaryGradientButton(
                          text: 'Track Request',
                          icon: Icons.arrow_forward_rounded,
                          onTap: () {
                            // Get.toNamed(Routes.trackRequest);
                          },
                        ),
                        const SizedBox(height: 16),
                        SecondaryTextButton(
                          text: 'Back to Dashboard',
                          onTap: () {
                            Get.back();
                          },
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