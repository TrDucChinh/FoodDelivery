import 'package:flutter/material.dart';
import 'package:food_delivery_app/configs/routes/app_routers.dart';
import 'package:food_delivery_app/configs/theme/app_color.dart';
import 'package:go_router/go_router.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final isLargeTablet = screenWidth > 900;
    
    final horizontalPadding = isTablet ? 20.0 : 16.0;
    final verticalPadding = isTablet ? 20.0 : 16.0;
    final iconSize = isTablet ? 24.0 : 20.0;
    final spacing = isTablet ? 16.0 : 12.0;
    final borderRadius = isTablet ? 12.0 : 10.0;
    
    return GestureDetector(
      onTap: () {
        context.push(RoutersPath.search);
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content: Text('Search'),
        //     duration: Duration(seconds: 1),
        //   ),
        // );
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        decoration: BoxDecoration(
          color: AppColors.lightGrey,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          children: [
            Icon(
              Icons.search,
              color: Color(0xFF676767),
              size: iconSize,
            ),
            SizedBox(width: spacing),
            Expanded(
              child: Text(
                'Search dishes, restaurants',
                style: TextStyle(
                  color: Color(0xFF676767),
                  fontSize: isLargeTablet ? 18 : (isTablet ? 16 : 14),
                  fontFamily: 'Sen',
                  letterSpacing: -0.33,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}