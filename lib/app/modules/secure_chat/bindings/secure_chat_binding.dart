import 'package:get/get.dart';
import '../controllers/secure_chat_controller.dart';

class SecureChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SecureChatController>(() => SecureChatController());
  }
}