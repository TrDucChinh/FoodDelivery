

import 'package:flutter/material.dart';
import 'package:food_delivery_app/core/theme/app_color.dart';
import 'package:food_delivery_app/core/theme/text_styles.dart';


class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final double fontSize;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap, required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: AppTextStyles.categoryText.copyWith(
            color: isSelected ? Colors.white : AppColors.textColor,
          ),
        ),
      ),
    );
  }
}