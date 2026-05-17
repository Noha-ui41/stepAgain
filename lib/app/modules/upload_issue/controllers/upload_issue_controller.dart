import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/upload_media_action_model.dart';

class UploadIssueController extends GetxController {
  final mediaActions = <UploadMediaActionModel>[
    UploadMediaActionModel(
      title: 'Add Video',
      subtitle: 'Record movement or mechanical\n noise',
      icon: Icons.videocam_rounded,
      iconBackground: const Color(0xFFFFEBDC),
      iconColor: const Color(0xFF9B4D12),
    ),
    UploadMediaActionModel(
      title: 'Add Photo',
      subtitle: 'Capture still image of the issue',
      icon: Icons.photo_camera_rounded,
      iconBackground: const Color(0xFFEAF5FC),
      iconColor: const Color(0xFF67B7E8),
    ),
  ].obs;

  final attachedMedia = <UploadMediaActionModel>[].obs;

  void addVideo() {
    attachedMedia.add(mediaActions[0]);
  }

  void addPhoto() {
    attachedMedia.add(mediaActions[1]);
  }

  void clearMedia() {
    attachedMedia.clear();
  }

  void onNext() {
    Get.snackbar(
      'Next',
      'Proceed to the next step',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}