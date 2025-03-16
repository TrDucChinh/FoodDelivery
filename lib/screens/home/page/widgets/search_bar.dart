import 'package:flutter/material.dart';
import 'package:food_delivery_app/configs/theme/app_color.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: Color(0xFF676767),
            size: 20,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Search dishes, restaurants',
              style: TextStyle(
                color: Color(0xFF676767),
                fontSize: 14,
                fontFamily: 'Sen',
                letterSpacing: -0.33,
              ),
            ),
          ),
        ],
      ),
    );
  }
}