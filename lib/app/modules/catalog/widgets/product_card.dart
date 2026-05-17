import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/modules/product_details/models/product_model.dart';
import 'package:step_agine/app/routes/app_routes.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(18),

            child: Image.network(
              image,
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            title,

            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            description,

            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Color(0xFF6B7280),
            ),
          ),

          const SizedBox(height: 18),

          Container(
            width: double.infinity,
            height: 52,

            decoration: BoxDecoration(
              color: const Color(0xFFF4F7FA),
              borderRadius: BorderRadius.circular(16),
            ),

            alignment: Alignment.center,

            child: InkWell(
              onTap: () {
                Get.toNamed(
                   Routes.productDetails,
                   arguments: ProductModel(
                   title: title,
                   subtitle: description,
                   badge: 'NEW',
                   imageUrl: image,
                       ),
                     );
              },
              child: Text(
              'View Details',

              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF67B7E8),
              ),
            ),
            )
          ),
        ],
      ),
    );
  }
}