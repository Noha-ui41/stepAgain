import 'package:get/get.dart';
import 'package:step_agine/app/modules/ai_analysis/model/ai_analysis_model.dart';


class AiAnalysisController extends GetxController {
  final selectedIndex = 1.obs;

  final options = <AnalysisOptionModel>[
    AnalysisOptionModel(
      title: 'Simple fix',
      description: 'Software recalibration or basic cleaning\nthat can be done at home.',
      iconName: 'sparkle',
    ),
    AnalysisOptionModel(
      title: 'Technician visit',
      description: 'Professional assessment and hands-on\nadjustment by a certified specialist.',
      iconName: 'technician',
      recommended: true,
      confidence: 94,
    ),
    AnalysisOptionModel(
      title: 'Part replacement',
      description: 'Removal of aged components and\ninstallation of new certified hardware.',
      iconName: 'parts',
    ),
  ];
}