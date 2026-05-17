import 'package:flutter/material.dart';
import '../widgets/delivery_map_widget.dart';
import '../widgets/delivery_status_card.dart';
import '../widgets/product_details_widget.dart';
import '../widgets/last_update_widget.dart';
import '../widgets/weather_widget.dart';
import '../widgets/support_widget.dart';
import '../widgets/back_home_button.dart';

class DeliveryStatusView extends StatelessWidget {
  const DeliveryStatusView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              DeliveryMapWidget(),
              const SizedBox(height: 16),

              DeliveryStatusCard(),
              const SizedBox(height: 16),

              ProductDetailsWidget(),
              const SizedBox(height: 16),

              LastUpdateWidget(),
              const SizedBox(height: 12),

              WeatherWidget(),
              const SizedBox(height: 12),

              SupportWidget(),
              const SizedBox(height: 20),

              BackHomeButton(),
            ],
          ),
        ),
      ),
    );
  }
}