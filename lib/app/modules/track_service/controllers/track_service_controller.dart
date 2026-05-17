import 'package:get/get.dart';
import '../models/track_step_model.dart';

class TrackServiceController extends GetxController {
  final selectedNavIndex = 2.obs;
  final currentStepIndex = 1.obs;

  final ticketId = '#PX-TRACK-2024';

  final description =
      'Monitoring your prosthetic maintenance request in real-time. Our specialized clinical technicians are prioritizing your mobility.';

  final steps = <TrackStepModel>[
    const TrackStepModel(
      title: 'Request sent',
      subtitle: 'Maintenance request logged via mobile portal.',
      time: 'OCT 24, 09:15 AM',
    ),
    const TrackStepModel(
      title: 'Approved',
      subtitle: 'Clinical supervisor verified the component wear report.',
      time: 'CURRENT STATUS',
    ),
    const TrackStepModel(
      title: 'Technician assigned',
      subtitle: 'Assigning the best expert for your specific model.',
      time: '',
    ),
    const TrackStepModel(
      title: 'On the way',
      subtitle: 'Field technician en route to your registered location.',
      time: '',
    ),
    const TrackStepModel(
      title: 'Fixing',
      subtitle: 'Maintenance and safety calibration in progress.',
      time: '',
    ),
    const TrackStepModel(
      title: 'Completed',
      subtitle: 'Device cleared for full physical activity.',
      time: '',
    ),
  ];

  final deviceName = 'Cyber-Limb Gen 4';
  final lastService = '6 Months ago';
  final warranty = 'Expiring soon';

  void setCurrentStep(int index) {
    currentStepIndex.value = index;
  }

  void changeNav(int index) {
    selectedNavIndex.value = index;
  }
}