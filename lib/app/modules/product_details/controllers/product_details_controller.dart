import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductDetailsController extends GetxController {
  late final ProductModel product;

  final selectedNavIndex = 1.obs;

  final specs = [
    {
      'label': 'WEIGHT',
      'value': '1.2 kg',
      'icon': 'weight',
    },
    {
      'label': 'BATTERY LIFE',
      'value': '48 Hours',
      'icon': 'battery',
    },
    {
      'label': 'WARRANTY',
      'value': '2 Years',
      'icon': 'shield',
    },
    {
      'label': 'MATERIAL',
      'value': 'Carbon Fiber',
      'icon': 'material',
    },
  ];

  @override
  void onInit() {
    super.onInit();
    product = Get.arguments as ProductModel;
  }

  void changeNav(int index) {
    selectedNavIndex.value = index;
  }
}