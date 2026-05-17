import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import '../controllers/product_details_controller.dart';
import '../widgets/blank_action_button.dart';
import '../widgets/ignore_back_button.dart';
import '../widgets/product_details_app_bar.dart';
import '../widgets/product_hero_card.dart';
import '../widgets/specs_grid.dart';
import '../widgets/specs_header_row.dart';

class ProductDetailsView extends GetView<ProductDetailsController> {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProductDetailsAppBar(),
              const SizedBox(height: 16),
          
              ProductHeroCard(
                imageUrl: controller.product.imageUrl,
                badge: controller.product.badge,
                category: controller.product.subtitle,
                title: controller.product.title,
              ),
          
              const SizedBox(height: 18),
              const SpecsHeaderRow(),
              const SizedBox(height: 12),
          
              SpecsGrid(specs: controller.specs),
          
              const SizedBox(height: 18),
              const BlankActionButton(),
              const SizedBox(height: 10),
              const IgnoreBackButton(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}