import 'package:flutter/material.dart';

class ServiceModeCard extends StatelessWidget {
  final String title;
  final String iconName;
  final bool selected;
  final VoidCallback onTap;

  const ServiceModeCard({
    super.key,
    required this.title,
    required this.iconName,
    required this.selected,
    required this.onTap,
  });

  IconData _getIcon() {
    switch (iconName) {
      case 'home':
        return Icons.home_rounded;

      case 'center':
        return Icons.medical_services_outlined;

      default:
        return Icons.circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 112,
          decoration: BoxDecoration(
            color:
                selected
                    ? const Color(0xFF67B7E8)
                    : Colors.white,

            borderRadius: BorderRadius.circular(18),

            border: Border.all(
              color:
                  selected
                      ? const Color(0xFF2F6EA9)
                      : const Color(0xFFE7EEF5),
              width: selected ? 2 : 1,
            ),

            boxShadow: [
              BoxShadow(
                color:
                    selected
                        ? const Color(
                          0xFF67B7E8,
                        ).withValues(alpha: 0.28)
                        : Colors.black12,

                blurRadius: selected ? 16 : 10,

                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getIcon(),
                size: 34,
                color:
                    selected
                        ? Colors.white
                        : const Color(0xFF4B5563),
              ),

              const SizedBox(height: 12),

              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,

                  color:
                      selected
                          ? Colors.white
                          : const Color(0xFF374151),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}