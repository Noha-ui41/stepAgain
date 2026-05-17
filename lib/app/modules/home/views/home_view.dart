import 'package:flutter/material.dart';
import 'package:step_agine/app/modules/home/widgets/alert_widget.dart';
import 'package:step_agine/app/modules/widget/custom_bottom_nav.dart';
import 'package:step_agine/app/modules/home/widgets/header_widget.dart';
import '../widgets/search_widget.dart';
import '../widgets/services_widget.dart';
import '../widgets/maintenance_widget.dart';
import '../widgets/medical_card_widget.dart';
import '../widgets/community_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6F8),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              HeaderWidget(),
              SizedBox(height: 12),

              SearchWidget(),
              SizedBox(height: 16),

              ServicesWidget(),
              SizedBox(height: 20),

              MaintenanceWidget(),
              SizedBox(height: 20),

              MedicalCardWidget(),
              SizedBox(height: 20),

              AlertsWidget(),
              SizedBox(height: 20),

              CommunityWidget(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNav(),
    );
  }
}