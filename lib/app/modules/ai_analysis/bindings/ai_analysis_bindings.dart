import 'package:get/get.dart';
import '../controllers/ai_analysis_controller.dart';

class AiAnalysisBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AiAnalysisController>(() => AiAnalysisController());
  }
}