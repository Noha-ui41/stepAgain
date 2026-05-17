
import 'package:get/get.dart';
import '../models/service_mode_model.dart';
import '../models/time_slot_model.dart';

class ScheduleServiceController extends GetxController {
  final selectedServiceModeIndex = 0.obs;
  final selectedDateIndex = 4.obs; // selected day in month grid
  final selectedTimeSlotIndex = 2.obs;

  final currentMonth = 'September 2024'.obs;

  final serviceModes = <ServiceModeModel>[
    ServiceModeModel(title: 'Home Visit', iconName: 'home'),
    ServiceModeModel(title: 'Visit Center', iconName: 'center'),
  ];

  final weekDays = const ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

  final calendarDays = <String>[
    '26', '27', '28', '29', '30', '1', '2',
    '3', '4', '5', '6', '7', '8', '9',
    '10', '11', '12', '13', '14', '15',
  ];

  final timeSlots = <TimeSlotModel>[
    TimeSlotModel(time: '09:00 AM'),
    TimeSlotModel(time: '10:30 AM'),
    TimeSlotModel(time: '01:00 PM'),
    TimeSlotModel(time: '02:30 PM'),
    TimeSlotModel(time: '04:00 PM'),
    TimeSlotModel(time: '05:30 PM', disabled: true),
  ];

  void selectServiceMode(int index) {
    selectedServiceModeIndex.value = index;
  }

  void selectDate(int index) {
    selectedDateIndex.value = index;
  }

  void selectTimeSlot(int index) {
    if (timeSlots[index].disabled) return;
    selectedTimeSlotIndex.value = index;
  }

  void nextMonth() {
    //chanage month here
  }

  void previousMonth() {
    //chanage month here
  }

  void confirmAppointment() {
    Get.snackbar(
      'Confirmed',
      'Appointment has been scheduled',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}