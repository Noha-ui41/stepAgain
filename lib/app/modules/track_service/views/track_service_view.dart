import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/track_service/widgets/track_serviece_app_bar.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import '../controllers/track_service_controller.dart';
import '../widgets/device_service_card.dart';
import '../widgets/ticket_chip.dart';
import '../widgets/track_timeline_card.dart';

class TrackServiceView extends GetView<TrackServiceController> {
  const TrackServiceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 246, 247, 248),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const TrackServiceAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Track Service',
                          style: TextStyle(
                            fontSize: 34,
                            height: 1.0,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          controller.description,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.45,
                            color: Color(0xFF5B6472),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 14),
                        TicketChip(ticketId: controller.ticketId),
                        const SizedBox(height: 16),
                        const TrackTimelineCard(),
                        const SizedBox(height: 16),
                        const DeviceServiceCard(
                          deviceName: 'Cyber-Limb Gen 4',
                          lastService: '6 Months ago',
                          warranty: 'Expiring soon',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}