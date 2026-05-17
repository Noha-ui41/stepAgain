import 'package:flutter/material.dart';
import 'spec_card.dart';

class SpecsGrid extends StatelessWidget {
  final List<Map<String, String>> specs;

  const SpecsGrid({
    super.key,
    required this.specs,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: specs.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.05,
      ),
      itemBuilder: (context, index) {
        final item = specs[index];
        return SpecCard(
          label: item['label'] ?? '',
          value: item['value'] ?? '',
          iconName: item['icon'] ?? '',
        );
      },
    );
  }
}