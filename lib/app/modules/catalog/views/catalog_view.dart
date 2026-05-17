import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';

import '../widgets/catalog_search_section.dart';
import '../widgets/product_card.dart';

class CatalogView extends GetView {
  const CatalogView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),

          child: SingleChildScrollView(
            child: Column(
              children: [

                const SizedBox(height: 18),

                const CatalogSearchSection(),

                const SizedBox(height: 24),

                ProductCard(
                  image:
                      'assets/images/catalog.png',
                  title: 'Aero-Balance Leg',
                  description:
                      'Advanced pneumatic cushioning and\nhydraulic damping for smooth, effortless\nnatural gait.',
                ),

                const SizedBox(height: 22),

                ProductCard(
                  image:
                      'assets/images/catalog2.png',
                  title: 'Little-Step Pro',
                  description:
                      'Growth-adjustable components with\ndurable, skin-friendly polymer coatings\nfor active play.',
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNav(),
    );
  }
}