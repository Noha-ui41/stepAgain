import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/routes/app_routes.dart';
import '../controllers/ai_analysis_controller.dart';
import '../widgets/ai_analysis_app_bar.dart';
import '../widgets/analysis_intro.dart';
import '../widgets/analysis_option_card.dart';
import '../widgets/continue_button.dart';
import '../widgets/diagnostic_chip.dart';

class AiAnalysisView extends GetView<AiAnalysisController> {
  const AiAnalysisView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const AiAnalysisAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const DiagnosticChip(),
                        const SizedBox(height: 12),
                        const AnalysisIntro(),
                        const SizedBox(height: 18),
                        Obx(
                          () => Column(
                            children: List.generate(controller.options.length, (index) {
                              final item = controller.options[index];
                              final selected = controller.selectedIndex.value == index;
          
                              return AnalysisOptionCard(
                                title: item.title,
                                description: item.description,
                                iconName: item.iconName,
                                recommended: item.recommended,
                                confidence: item.confidence,
                                selected: selected,
                                onTap: () => controller.selectedIndex.value = index,
                              );
                            }),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ContinueButton(),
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