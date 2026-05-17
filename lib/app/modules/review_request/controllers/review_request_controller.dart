import 'package:get/get.dart';
import '../models/selected_center_model.dart';
import '../models/uploaded_doc_model.dart';

class ReviewRequestController extends GetxController {
  final selectedDocIndex = 0.obs;

  final uploadedDocs = <UploadedDocModel>[
    UploadedDocModel(
      title: 'Uploaded 1',
      subtitle: 'Front view',
      imageAsset: 'assets/images/review_doc_1.png',
    ),
    UploadedDocModel(
      title: 'Uploaded 2',
      subtitle: 'Side view',
      imageAsset: 'assets/images/review_doc_2.png',
    ),
    UploadedDocModel(
      title: 'Add More',
      subtitle: 'Upload additional media',
      isAddMore: true,
    ),
  ];

  final selectedCenter = SelectedCenterModel(
    name: 'St. Jude Ortho Care',
    address: '1282 Medical Plaza, Suite 400',
    city: 'North Austin, TX',
    zip: '78758',
  );

  final scheduledDay = 'sep 7';
  final scheduledDate = 'Thursday, 2024';
  final scheduledTime = '01:00';
  final scheduledPeriod = 'AM (CST)';

  void selectDoc(int index) {
    selectedDocIndex.value = index;
  }

  void changeCenter() {
    Get.snackbar(
      'Change Center',
      'Open center selection screen',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void saveDraft() {
    Get.snackbar(
      'Saved',
      'Draft saved',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void submitRequest() {
    Get.snackbar(
      'Submitted',
      'Maintenance request sent',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}