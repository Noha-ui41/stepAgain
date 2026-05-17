import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import 'package:step_agine/app/routes/app_routes.dart';
import '../controllers/choose_center_controller.dart';
import '../widgets/available_center_item.dart';
import '../widgets/choose_center_app_bar.dart';
import '../widgets/choose_center_header.dart';
import '../widgets/section_title_row.dart';
import '../widgets/suggested_center_card.dart';

class ChooseCenterView extends GetView<ChooseCenterController> {
  const ChooseCenterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const ChooseCenterAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ChooseCenterHeader(),
                        const SizedBox(height: 22),
                        const SectionTitleRow(
                          title: 'Suggested Centers',
                        ),
                        const SizedBox(height: 14),
                        ...controller.suggestedCenters.map(
                          (center) => SuggestedCenterCard(
                            center: center,
                            onTap: () { 
                              Get.toNamed(Routes.aiAnalysis);
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        const SectionTitleRow(
                          title: 'All Available Centers',
                          actionText: 'Filter',
                        ),
                        const SizedBox(height: 14),
                        ...controller.availableCenters.map(
                          (center) => AvailableCenterItem(
                            center: center,
                            onTap: () {},
                          ),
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