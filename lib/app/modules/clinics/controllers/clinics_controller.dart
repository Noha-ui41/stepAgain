import 'package:get/get.dart';
import '../models/clinic_model.dart';

class ClinicsController extends GetxController {
  final selectedFilter = 0.obs;

  final filters = <String>[
    'All Centers',
    'Top Rated',
    'Nearby',
  ];

  final clinics = <ClinicModel>[
    ClinicModel(
      title: 'North Star Bionics Institute',
      specialty: 'Prosthetic & Orthotic Clinic',
      rating: '4.9',
      patients: '1.2k patients',
      distance: '2.4 miles away',
      status: 'Open Now',
      badge: 'TOP RATED',
      image:
          'https://images.unsplash.com/photo-1576765607924-3f7b8410a787?auto=format&fit=crop&w=900&q=80',
    ),
    ClinicModel(
      title: 'The Kinetic Pavilion',
      specialty: 'Rehabilitation Center',
      rating: '5.0',
      patients: '2.1k patients',
      distance: '5.2 miles away',
      status: '24/7 Access',
      badge: 'TOP RATED',
      image:
          'https://images.unsplash.com/photo-1580281657527-47f249e8f9d6?auto=format&fit=crop&w=900&q=80',
    ),
    ClinicModel(
      title: 'Unity Prosthetic Center',
      specialty: 'Pediatric Specialty',
      rating: '4.6',
      patients: '510 patients',
      distance: '3.1 miles away',
      status: 'Closes 8PM',
      badge: 'PEDIATRIC SPECIALTY',
      image:
          'https://images.unsplash.com/photo-1516549655169-df83a0774514?auto=format&fit=crop&w=900&q=80',
    ),
  ].obs;

  void setFilter(int index) {
    selectedFilter.value = index;
  }

  void toggleFavorite(int index) {
    final item = clinics[index];
    clinics[index] = ClinicModel(
      title: item.title,
      specialty: item.specialty,
      rating: item.rating,
      patients: item.patients,
      distance: item.distance,
      status: item.status,
      badge: item.badge,
      image: item.image,
      isFavorite: !item.isFavorite,
    );
  }
}