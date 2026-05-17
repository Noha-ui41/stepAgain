import 'package:get/get.dart';
import '../controllers/review_request_controller.dart';

class ReviewRequestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReviewRequestController>(() => ReviewRequestController());
  }
}