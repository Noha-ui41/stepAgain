import 'package:flutter/material.dart';

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: const BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.vertical(
          top: Radius.circular(26),
        ),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [

          Container(
            width: 40,
            height: 5,

            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(30),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "FILTER OPTIONS",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          ListTile(
            leading: const Icon(Icons.accessibility_new),
            title: const Text("Upper Limbs"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.directions_walk),
            title: const Text("Lower Limbs"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Components"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.build),
            title: const Text("Accessories"),
            onTap: () {},
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}