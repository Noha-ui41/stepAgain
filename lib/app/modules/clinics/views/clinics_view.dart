import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import '../controllers/clinics_controller.dart';
import '../widgets/clinic_card_widget.dart';
import '../widgets/clinics_filters_row.dart';
import '../widgets/clinics_search_bar.dart';
import '../widgets/clinics_top_bar.dart';

class ClinicsView extends GetView<ClinicsController> {
  const ClinicsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 250, 255),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ClinicsTopBar(),
                const SizedBox(height: 16),

                const Text(
                  'DIRECTORY',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.8,
                    color: Color(0xFF8AAFC6),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),

                const Text(
                  'Prosthetic Centers',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 14),

                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F1EA),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.emoji_events_outlined,
                          size: 20, color: Color(0xFFB66B2E)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "TODAY'S ACHIEVEMENT",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFFB88A5C),
                                letterSpacing: 1,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Your steps today are tomorrow’s success',
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.2,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.close, size: 16, color: Color(0xFFC7B39C)),
                    ],
                  ),
                ),

                const SizedBox(height: 14),
                const ClinicsSearchBar(),
                const SizedBox(height: 14),

                Container(
                  height: 44,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                       Color(0xFF2F6EA9),
                       Color(0xFF67B7E8),

                       Color(0xFF4FB3F6),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.tune_rounded, color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Advanced Filters',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),
                const ClinicsFiltersRow(),
                const SizedBox(height: 18),

                Obx(
                  () => ListView.builder(
                    itemCount: controller.clinics.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final clinic = controller.clinics[index];
                      return ClinicCardWidget(
                        clinic: clinic,
                        onFavoriteTap: () => controller.toggleFavorite(index),
                        onTap: () {
                          // Get.toNamed(Routes.clinicDetails);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF67B7E8),
        elevation: 6,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}