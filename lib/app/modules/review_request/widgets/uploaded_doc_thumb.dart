import 'package:flutter/material.dart';

class UploadedDocThumb extends StatelessWidget {
  final String? imageAsset;
  final bool isAddMore;
  final bool selected;

  const UploadedDocThumb({
    super.key,
    required this.imageAsset,
    required this.isAddMore,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    if (isAddMore) {
      return Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
            style: BorderStyle.solid,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_a_photo_outlined,
              size: 22,
              color: Color(0xFF9CA3AF),
            ),
            SizedBox(height: 4),
            Text(
              'ADD MORE',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w800,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? const Color(0xFF67B7E8) : const Color(0xFFE5E7EB),
          width: selected ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: imageAsset != null
            ? Image.asset(
                imageAsset!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return Container(
                    color: const Color(0xFFF3F4F6),
                    child: const Icon(
                      Icons.image_outlined,
                      color: Color(0xFF7EA6C6),
                    ),
                  );
                },
              )
            : Container(
                color: const Color(0xFFF3F4F6),
                child: const Icon(
                  Icons.image_outlined,
                  color: Color(0xFF7EA6C6),
                ),
              ),
      ),
    );
  }
}