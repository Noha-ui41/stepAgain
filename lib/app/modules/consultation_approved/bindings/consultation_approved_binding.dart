import 'package:get/get.dart';
import '../controllers/consultation_approved_controller.dart';

class ConsultationApprovedBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConsultationApprovedController>(
      () => ConsultationApprovedController(),
    );
  }
}