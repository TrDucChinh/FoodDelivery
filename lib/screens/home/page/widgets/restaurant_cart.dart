import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_delivery_app/configs/theme/app_color.dart';

class RestaurantCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String categories;
  final double rating;
  final String deliveryFee;
  final String deliveryTime;

  const RestaurantCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.categories,
    required this.rating,
    required this.deliveryFee,
    required this.deliveryTime,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final isLargeTablet = screenWidth > 900;
    
    final imageHeight = isLargeTablet ? 180.0 : (isTablet ? 160.0 : 140.0);
    final spacing = isTablet ? 12.0 : 8.0;
    final iconSize = isTablet ? 24.0 : 20.0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            imageUrl,
            width: double.infinity,
            height: imageHeight,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: spacing),
        Text(
          name,
          style: TextStyle(
            color: Color(0xFF181C2E),
            fontSize: isLargeTablet ? 24 : (isTablet ? 22 : 20),
            fontFamily: 'Sen',
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: spacing * 0.6),
        Text(
          categories,
          style: TextStyle(
            color: Color(0xFFA0A5BA),
            fontSize: isTablet ? 16 : 14,
            fontFamily: 'Sen',
          ),
        ),
        SizedBox(height: spacing * 1.6),
        Row(
          children: [
            // Rating
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/Star.svg',
                  width: iconSize,
                  height: iconSize,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: spacing * 0.5),
                Text(
                  rating.toString(),
                  style: TextStyle(
                    color: Color(0xFF181C2E),
                    fontSize: isTablet ? 18 : 16,
                    fontFamily: 'Sen',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(width: screenWidth * 0.08),
            // Delivery Fee
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/Car.svg',
                  width: iconSize,
                  height: iconSize,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: spacing * 0.5),
                Text(
                  deliveryFee,
                  style: TextStyle(
                    color: Color(0xFF181C2E),
                    fontSize: isTablet ? 16 : 14,
                    fontFamily: 'Sen',
                  ),
                ),
              ],
            ),
            SizedBox(width: screenWidth * 0.08),
            // Delivery Time
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/Watch.svg',
                  width: iconSize,
                  height: iconSize,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: spacing * 0.5),
                Text(
                  deliveryTime,
                  style: TextStyle(
                    color: Color(0xFF181C2E),
                    fontSize: isTablet ? 16 : 14,
                    fontFamily: 'Sen',
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}