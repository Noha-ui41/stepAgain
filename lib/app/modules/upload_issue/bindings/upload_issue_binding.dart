import 'package:get/get.dart';
import '../controllers/upload_issue_controller.dart';

class UploadIssueBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UploadIssueController>(
      () => UploadIssueController(),
    );
  }
}