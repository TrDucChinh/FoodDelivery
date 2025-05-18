import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:food_delivery_app/core/theme/app_color.dart';
import 'package:food_delivery_app/features/restaurant_detail/bloc/restaurant_detail_bloc.dart';
import 'package:food_delivery_app/features/restaurant_detail/bloc/restaurant_detail_event.dart';

class RestaurantCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final List<String> categories;
  final double rating;
  final String deliveryFee;
  final String deliveryTime;
  final String restaurantId;

  const RestaurantCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.categories,
    required this.rating,
    required this.deliveryFee,
    required this.deliveryTime,
    required this.restaurantId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<RestaurantDetailBloc>().add(LoadRestaurantDetailsEvent(restaurantId: restaurantId));
        context.pushNamed('restaurantDetail');
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              categories.join(' • '),
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textColor.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.star, color: AppColors.primary, size: 16),
                const SizedBox(width: 4),
                Text(
                  rating.toString(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 16),
                Icon(Icons.local_shipping, color: AppColors.primary, size: 16),
                const SizedBox(width: 4),
                Text(
                  deliveryFee,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 16),
                Icon(Icons.access_time, color: AppColors.primary, size: 16),
                const SizedBox(width: 4),
                Text(
                  deliveryTime,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}