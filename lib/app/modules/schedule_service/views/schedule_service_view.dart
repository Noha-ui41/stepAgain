import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/schedule_service_controller.dart';
import '../widgets/confirm_button.dart';
import '../widgets/date_picker_card.dart';
import '../widgets/schedule_service_app_bar.dart';
import '../widgets/service_mode_section.dart';
import '../widgets/small_note_text.dart';
import '../widgets/time_slots_section.dart';

class ScheduleServiceView extends GetView<ScheduleServiceController> {
  const ScheduleServiceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const ScheduleServiceAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ServiceModeSection(),
                        const SizedBox(height: 18),
                        const DatePickerCard(),
                        const SizedBox(height: 18),
                        const TimeSlotsSection(),
                        const SizedBox(height: 18),
                        ConfirmButton(
                          onTap: controller.confirmAppointment,
                        ),
                        const SizedBox(height: 12),
                        const SmallNoteText(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}