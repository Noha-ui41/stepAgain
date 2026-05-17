import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/consultation_approved/models/consultation_approved_model.dart';
import 'package:step_agine/app/modules/consultation_approved/widgets/consultation_info_card.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import 'package:step_agine/app/routes/app_routes.dart';
import '../controllers/consultation_approved_controller.dart';
import '../widgets/approval_icon_widget.dart';
import '../widgets/approval_title_widget.dart';
import '../widgets/consultation_approved_app_bar.dart';
import '../widgets/primary_action_button.dart';


class ConsultationApprovedView extends GetView<ConsultationApprovedController> {
  const ConsultationApprovedView({super.key});

  @override
  Widget build(BuildContext context) {
    final data = controller.consultation;
    if (data == null) {
      return Scaffold(
        body: Center(
          child: Text(
            'No consultation data available.',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 251, 251, 251),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ConsultationApprovedAppBar(),
                const SizedBox(height: 22),

                const Center(child: ApprovalIconWidget()),
                const SizedBox(height: 28),

                ApprovalTitleWidget(
                  clinicName: controller.consultation!.clinicName,
                ),

                const SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: ConsultationInfoCard(),
                ),

                const SizedBox(height: 28),

                PrimaryActionButton(

                  text: 'Go to Consultation Chat',
                  
                  onTap: () {
                     Get.toNamed(
                       Routes.consultationChat,
                       );
                  },
                ),

                const SizedBox(height: 14),

                const Center(
                  child: Text(
                    'You will be notified 5 minutes before the session starts.\nPlease ensure your sensory interface is calibrated.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.4,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}