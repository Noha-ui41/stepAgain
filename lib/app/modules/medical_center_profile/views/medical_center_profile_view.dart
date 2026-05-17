import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import '../controllers/medical_center_profile_controller.dart';
import '../widgets/book_button.dart';
import '../widgets/clinician_card.dart';
import '../widgets/location_section.dart';
import '../widgets/profile_header_card.dart';
import '../widgets/profile_top_bar.dart';
import '../widgets/services_section.dart';
import '../widgets/specialties_section.dart';
import '../widgets/stats_row.dart';

class MedicalCenterProfileView extends GetView<MedicalCenterProfileController> {
  const MedicalCenterProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 250, 251),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              children: [
                const ProfileTopBar(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      ProfileHeaderCard(),
                      SizedBox(height: 14),
                      StatsRow(),
                      SizedBox(height: 18),
                      SpecialtiesSection(),
                      SizedBox(height: 18),
                      ServicesSection(),
                      SizedBox(height: 18),
                      ClinicianCard(
                        name: 'Dr. Ahmed Mohamed',
                        title: 'Head of Prosthetics Department',
                      ),
                      SizedBox(height: 10),
                      ClinicianCard(
                        name: 'Dr. Sarah Ibrahim',
                        title: 'Gait Analysis Specialist',
                      ),
                      SizedBox(height: 18),
                      LocationSection(),
                      SizedBox(height: 18),
                      BookButton(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNav(),
    );
  }
}