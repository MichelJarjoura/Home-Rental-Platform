import 'package:airbnb_v1/controllers/filter_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const FilterChip({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final filterController = Get.find<FilterController>();

    return Obx(() {
      bool selected = filterController.isSelected(label);
      return InkWell(
        onTap: () => filterController.activateFilter(label),
        borderRadius: BorderRadius.circular(30),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Color(0xFFE11D48) : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected ? Colors.white : Colors.grey.shade700,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: selected ? Colors.white : Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
