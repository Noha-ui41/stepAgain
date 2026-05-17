import 'package:get/get.dart';
import '../controllers/consultation_chat_controller.dart';

class ConsultationChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConsultationChatController>(
      () => ConsultationChatController(),
    );
  }
}