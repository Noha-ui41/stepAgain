import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/consultation_approved/models/consultation_approved_model.dart';
import 'package:step_agine/app/modules/secure_chat/widgets/payment_method_title.dart';
import 'package:step_agine/app/routes/app_routes.dart';
import '../controllers/secure_chat_controller.dart';
import '../widgets/center_option_card.dart';
import '../widgets/consultation_fee_box.dart';
import '../widgets/page_header_widget.dart';
import '../widgets/primary_gradient_button.dart';
import '../widgets/section_title_widget.dart';
import '../widgets/secure_chat_app_bar.dart';
import '../widgets/time_slot_button.dart';

class SecureChatView extends GetView<SecureChatController> {
  const SecureChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 18),
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SecureChatAppBar(),
                  const SizedBox(height: 18),
                  const PageHeaderWidget(),
                  const SizedBox(height: 22),

                  const SectionTitleWidget(title: '1. SELECT CENTER'),
                  const SizedBox(height: 12),

                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: CenterOptionCard(
                            icon: Icons.star_border_rounded,
                            title: controller.centers[0].title,
                            subtitle: controller.centers[0].subtitle,
                            selected: controller.selectedCenterIndex.value == 0,
                            onTap: () => controller.selectCenter(0),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: CenterOptionCard(
                            icon: Icons.apartment_rounded,
                            title: controller.centers[1].title,
                            subtitle: controller.centers[1].subtitle,
                            selected: controller.selectedCenterIndex.value == 1,
                            onTap: () => controller.selectCenter(1),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),
                  const SectionTitleWidget(title: '2. CHOOSE TIME SLOT'),
                  const SizedBox(height: 12),

                 GetBuilder<SecureChatController>(
  builder: (controller) {
    return GridView.builder(
      itemCount: controller.timeSlots.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.1,
      ),
      itemBuilder: (context, index) {
        return TimeSlotButton(
          text: controller.timeSlots[index],
          selected: controller.selectedTimeIndex == index,
          onTap: () {
            controller.selectTime(index);
          },
        );
      },
    );
  },
),

                  const SizedBox(height: 22),
                  const SectionTitleWidget(title: '3. PAYMENT METHOD'),
                  const SizedBox(height: 12),

                  Obx(
                    () => Column(
                      children: List.generate(controller.payments.length, (index) {
                        final item = controller.payments[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: PaymentMethodTile(
                            title: item['title']!,
                            subtitle: item['subtitle']!,
                            selected: controller.selectedPaymentIndex.value == index,
                            onTap: () => controller.selectPayment(index),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 10),
                  const ConsultationFeeBox(),
                  const SizedBox(height: 28),

                  PrimaryGradientButton(
                    text: 'Pay & Request Chat >',
                    onTap: () {
                      Get.toNamed(
                    Routes.consultationApproved,
                    arguments: ConsultationApprovedModel(
                     clinicName: 'North Star Bionics',
                    specialistName: 'Dr. Adrian Vance',
                    specialistTitle: 'Senior Bionic Prosthetic Specialist',
                    scheduledTime: 'Today, 2:00 PM',
                    consultationId: 'NSB-8842-X',
                      ),
                     );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}