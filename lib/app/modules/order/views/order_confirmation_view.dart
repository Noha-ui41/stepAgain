import 'package:flutter/material.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import '../widgets/order_status_widget.dart';
import '../widgets/product_summary_widget.dart';
import '../widgets/pharmacy_info_widget.dart';
import '../widgets/address_widget.dart';
import '../widgets/price_summary_widget.dart';
import '../widgets/order_button_widget.dart';

class OrderConfirmationView extends StatelessWidget {
  const OrderConfirmationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [

              OrderStatusWidget(),
              SizedBox(height: 16),

              ProductSummaryWidget(),
              SizedBox(height: 16),

              PharmacyInfoWidget(),
              SizedBox(height: 16),

              AddressWidget(),
              SizedBox(height: 16),

              PriceSummaryWidget(),
              SizedBox(height: 20),

              OrderButtonWidget(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNav(),
    );
  }
}