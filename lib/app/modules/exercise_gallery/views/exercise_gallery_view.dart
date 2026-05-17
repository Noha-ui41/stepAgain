import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/exercise_gallery/controllers/exercise_controller.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import '../widgets/category_chip_widget.dart';

import '../widgets/exercise_app_bar.dart';
import '../widgets/exercise_video_card.dart';
import '../widgets/page_header_widget.dart';
import '../widgets/search_bar_widget.dart';

class ExerciseGalleryView extends GetView<ExerciseGalleryController> {
  const ExerciseGalleryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
  child: SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const ExerciseAppBar(),

          const SizedBox(height: 18),

          const SearchBarWidget(),

          const SizedBox(height: 20),

          const CategoryChipWidget(
            text: 'Rehabilitation',
          ),

          const SizedBox(height: 24),

          const PageHeaderWidget(),

          const SizedBox(height: 26),

          ExerciseVideoCard(
            image: controller.exercises[0].image,
            badge: controller.exercises[0].badge ?? '',
            duration: controller.exercises[0].duration ?? '',
            title: controller.exercises[0].title,
          ),

          const SizedBox(height: 22),

          ExerciseVideoCard(
            image: controller.exercises[1].image,
            badge: controller.exercises[1].badge ?? '',
            duration: controller.exercises[1].duration ?? '',
            title: controller.exercises[1].title,
          ),
        ],
      ),
    ),
  ),
),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}