import 'package:get/get.dart';
import '../models/secure_chat_model.dart';

class SecureChatController extends GetxController {
  final selectedCenterIndex = 0.obs;
  final selectedTimeIndex = 2.obs;
  final selectedPaymentIndex = 0.obs;

  final centers = <SecureChatModel>[
    SecureChatModel(
      title: 'North Star',
      subtitle: 'Main Campus',
    ),
    SecureChatModel(
      title: 'Kinetic Pavilion',
      subtitle: 'West Wing',
    ),
  ].obs;

  final timeSlots = <String>[
    '09:00 AM',
    '10:30 AM',
    '11:00 AM',
    '01:30 PM',
    '02:45 PM',
    '04:00 PM',
  ].obs;

  final payments = <Map<String, String>>[
    {
      'title': 'Visa •••• 4242',
      'subtitle': 'EXPIRES 12/26',
    },
    {
      'title': 'Mastercard •••• 8812',
      'subtitle': 'EXPIRES 09/25',
    },
  ].obs;

  void selectCenter(int index) {
    selectedCenterIndex.value = index;
  }

  void selectTime(int index) {
    selectedTimeIndex.value = index;
    update();
  }

  void selectPayment(int index) {
    selectedPaymentIndex.value = index;
  }
}