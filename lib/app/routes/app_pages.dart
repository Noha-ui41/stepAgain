import 'package:get/get.dart';
import 'package:step_agine/app/modules/ai_analysis/bindings/ai_analysis_bindings.dart';
import 'package:step_agine/app/modules/ai_analysis/views/ai_analysis_view.dart';
import 'package:step_agine/app/modules/catalog/bindings/catalog_binding.dart';
import 'package:step_agine/app/modules/catalog/views/catalog_view.dart';
import 'package:step_agine/app/modules/chosse_center/bindings/choose_center_binding.dart';
import 'package:step_agine/app/modules/chosse_center/views/choose_center_view.dart';
import 'package:step_agine/app/modules/clinics/bindings/chinics_bindings.dart';
import 'package:step_agine/app/modules/clinics/views/clinics_view.dart';
import 'package:step_agine/app/modules/community/views/community_view.dart';
import 'package:step_agine/app/modules/community_chat/bindings/community_chat_binding.dart';
import 'package:step_agine/app/modules/community_chat/views/community_chat_view.dart';
import 'package:step_agine/app/modules/consultation_approved/bindings/consultation_approved_binding.dart';
import 'package:step_agine/app/modules/consultation_approved/views/consultation_approved_view.dart';
import 'package:step_agine/app/modules/consultation_chat/bindings/consultation_chat_bindings.dart';
import 'package:step_agine/app/modules/consultation_chat/views/consultation_chat_view.dart';
import 'package:step_agine/app/modules/delivery/views/delivery_status_view.dart';
import 'package:step_agine/app/modules/exercise_gallery/bindings/exercise_gallery_binding.dart';
import 'package:step_agine/app/modules/exercise_gallery/views/exercise_gallery_view.dart';
import 'package:step_agine/app/modules/maintenance_request/bindings/maintenance_request_bindings.dart';
import 'package:step_agine/app/modules/maintenance_request/views/maintenance_request_view.dart';
import 'package:step_agine/app/modules/medical_center_profile/bindings/medical_center_profile_binding.dart';
import 'package:step_agine/app/modules/medical_center_profile/views/medical_center_profile_view.dart';
import 'package:step_agine/app/modules/order/views/order_confirmation_view.dart';
import 'package:step_agine/app/modules/product_details/bindings/product_details_binding.dart';
import 'package:step_agine/app/modules/product_details/views/product_details_view.dart';
import 'package:step_agine/app/modules/request_sent/bindings/request_sent_binding.dart';
import 'package:step_agine/app/modules/request_sent/views/request_sent_view.dart';
import 'package:step_agine/app/modules/review_request/bindings/review_request_binding.dart';
import 'package:step_agine/app/modules/review_request/views/review_request_view.dart';
import 'package:step_agine/app/modules/schedule_service/bindings/schedule_service_binding.dart';
import 'package:step_agine/app/modules/schedule_service/views/schedule_service_view.dart';
import 'package:step_agine/app/modules/secure_chat/bindings/secure_chat_binding.dart';
import 'package:step_agine/app/modules/secure_chat/views/secure_chat_view.dart';
import 'package:step_agine/app/modules/track_service/bindings/track_service_binding.dart';
import 'package:step_agine/app/modules/track_service/views/track_service_view.dart';
import 'package:step_agine/app/modules/upload_issue/views/upload_issue_view.dart';
import 'package:step_agine/app/modules/upload_issue/bindings/upload_issue_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/bindings/home_binding.dart';
import 'app_routes.dart';
import 'package:flutter/material.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.home,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),

    GetPage(name: Routes.rehabVideo, page: () => ExerciseGalleryView(), binding: ExerciseGalleryBinding()),
    GetPage(name: Routes.category, page: () => Scaffold(body: Center(child: Text("Category")))),
    GetPage(name: Routes.profile, page: () => Scaffold(body: Center(child: Text("Profile")))),
    GetPage(name: Routes.orderconfirmation, page: () => OrderConfirmationView()),
    GetPage(name: Routes.deliverystatus, page: () => DeliveryStatusView()),
    GetPage(name: Routes.uploadIssue, page: () => UploadIssueView(), binding: UploadIssueBinding()),
    GetPage(name: Routes.community, page: () => CommunityView()),
    GetPage(name: Routes.maintenanceRequest, page: () => MaintenanceRequestView(), binding: MaintenanceRequestBinding()),
    GetPage(name: Routes.clinics, page: () => ClinicsView(), binding: ClinicsBinding()),
    GetPage(name: Routes.secureChat, page: () => SecureChatView(), binding: SecureChatBinding()),
    GetPage(name: Routes.communityChat, page: () => CommunityChatView(), binding: CommunityChatBinding()),
    GetPage(name: Routes.medicalCenterProfile, page: () => MedicalCenterProfileView(), binding: MedicalCenterProfileBinding() ),
    GetPage(name: Routes.catalog, page: () => CatalogView(), binding: CatalogBinding()),
    GetPage(name: Routes.productDetails, page: () => ProductDetailsView(), binding: ProductDetailsBinding()),
    GetPage(name: Routes.consultationApproved, page: () => ConsultationApprovedView(), binding: ConsultationApprovedBinding()),
    GetPage(name: Routes.consultationChat, page: () => ConsultationChatView(), binding: ConsultationChatBinding()),
    GetPage(name: Routes.chooseCenter, page: () => ChooseCenterView(), binding: ChooseCenterBinding()),
    GetPage(name: Routes.aiAnalysis, page: () => AiAnalysisView(), binding: AiAnalysisBinding()),
    GetPage(name: Routes.scheduleService, page: () => ScheduleServiceView(), binding: ScheduleServiceBinding()),
    GetPage(name: Routes.reviewRequest, page: () => ReviewRequestView(), binding: ReviewRequestBinding()),
    GetPage(name: Routes.requestSent, page: () => RequestSentView(), binding: RequestSentBinding()),
    GetPage(name: Routes.trackService, page: () => TrackServiceView(), binding: TrackServiceBinding()),
  ];
}