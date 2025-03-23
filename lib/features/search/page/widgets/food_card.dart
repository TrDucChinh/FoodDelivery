import 'package:flutter/material.dart';

class FoodCard extends StatelessWidget {
  final String title;
  final String restaurant;
  final double fontSize;
  final VoidCallback onTap;

  const FoodCard({
    super.key,
    required this.title,
    required this.restaurant,
    required this.fontSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.width > 640 ? 120 : 100,
            decoration: BoxDecoration(
              color: const Color(0xFFE5E7EB),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
              fontSize: fontSize,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            restaurant,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: const Color(0xFF6B7280),
              fontSize: fontSize * 0.875,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }
}