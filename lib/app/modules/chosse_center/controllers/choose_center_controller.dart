import 'package:get/get.dart';
import 'package:step_agine/app/modules/chosse_center/models/choose_center_model.dart';


class ChooseCenterController extends GetxController {
  final selectedNavIndex = 2.obs;

  final suggestedCenters = <CenterModel>[
    CenterModel(
      title: 'Advanced Mobility Hub',
      address: '124 Medical Plaza,\nDowntown',
      badge: 'PREVIOUS VISIT',
      rating: '4.9',
      reviews: '120 reviews',
      distance: '3.2 km',
      nextSlot: 'Today, 2:30 PM',
      buttonText: 'Select Center',
      highlighted: true,
      blueCard: false,
    ),
    CenterModel(
      title: 'St. Jude Ortho Care',
      subtitle: 'East Side Clinical Center',
      badge: 'NEAREST TO YOU',
      distance: '0.8 km away',
      buttonText: 'Select Center',
      highlighted: false,
      blueCard: true,
    ),
  ];

  final availableCenters = <CenterModel>[
    CenterModel(
      title: 'Precision Prosthetics Lab',
      rating: '4.7',
      reviews: '',
      distance: '5.4 km',
      buttonText: 'Select',
      imageUrl:
          'https://images.unsplash.com/photo-1516542076529-1ea3854896b6?auto=format&fit=crop&w=300&q=80',
    ),
    CenterModel(
      title: 'Elite Rehab Center',
      rating: '4.8',
      reviews: '',
      distance: '8.9 km',
      buttonText: 'Select',
      imageUrl:
          'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?auto=format&fit=crop&w=300&q=80',
    ),
  ];
}