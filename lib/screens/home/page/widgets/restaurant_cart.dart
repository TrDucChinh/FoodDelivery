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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imageUrl,
            width: double.infinity,
            height: 140,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 8),
        Text(
          name,
          style: TextStyle(
            color: Color(0xFF181C2E),
            fontSize: 20,
            fontFamily: 'Sen',
          ),
        ),
        SizedBox(height: 5),
        Text(
          categories,
          style: TextStyle(
            color: Color(0xFFA0A5BA),
            fontSize: 14,
            fontFamily: 'Sen',
          ),
        ),
        SizedBox(height: 13),
        Row(
          children: [
            // Rating
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/Star.svg',
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 4),
                Text(
                  rating.toString(),
                  style: TextStyle(
                    color: Color(0xFF181C2E),
                    fontSize: 16,
                    fontFamily: 'Sen',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(width: 40),
            // Delivery Fee
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/Car.svg',
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 4),
                Text(
                  deliveryFee,
                  style: TextStyle(
                    color: Color(0xFF181C2E),
                    fontSize: 14,
                    fontFamily: 'Sen',
                  ),
                ),
              ],
            ),
            SizedBox(width: 40),
            // Delivery Time
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/Watch.svg',
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 4),
                Text(
                  deliveryTime,
                  style: TextStyle(
                    color: Color(0xFF181C2E),
                    fontSize: 14,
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