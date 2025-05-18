import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../common/helpers/app_status_bar.dart';
import '../../../core/theme/app_color.dart';
import '../../home/page/widgets/restaurant_cart.dart';
import '../bloc/food_bloc.dart';
import '../bloc/food_event.dart';
import '../bloc/food_state.dart';

import 'package:food_delivery_app/models/food.dart';
import 'widgets/popular_item.dart';

class FoodItem extends StatelessWidget {
  final String query;

  const FoodItem({
    super.key,
    this.query = '',
  });

  @override
  Widget build(BuildContext context) {
    AppStatusBar.instance.setLightStatusBar();
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final iconSize = isTablet ? 48.0 : 40.0;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: BlocBuilder<FoodBloc, FoodState>(
        builder: (context, state) {
          if (state is FoodInitial) {
            if (query.isNotEmpty) {
              context.read<FoodBloc>().add(LoadFoodByCategory(query));
            } else {
              context.read<FoodBloc>().add(LoadFood());
            }
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FoodLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FoodError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.message}'),
                  ElevatedButton(
                    onPressed: () {
                      if (query.isNotEmpty) {
                        context.read<FoodBloc>().add(LoadFoodByCategory(query));
                      } else {
                        context.read<FoodBloc>().add(LoadFood());
                      }
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is FoodLoaded) {
            return SafeArea(
              child: Column(
                children: [
                  // Fixed Header
                  Padding(
                    padding: EdgeInsets.all(isTablet ? 24.0 : 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Back Button
                        InkWell(
                          onTap: () => context.pop(),
                          borderRadius: BorderRadius.circular(iconSize / 2),
                          child: Container(
                            width: iconSize,
                            height: iconSize,
                            decoration: BoxDecoration(
                              color: AppColors.lightGrey,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.chevron_left,
                                color: AppColors.darkGrey,
                                size: isTablet ? 28.0 : 24.0,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          query.toUpperCase(),
                          style: TextStyle(
                            fontSize: isTablet ? 22.0 : 20.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        // Filter Button
                        Container(
                          width: iconSize,
                          height: iconSize,
                          decoration: BoxDecoration(
                            color: AppColors.darkGrey,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.search,
                              color: AppColors.lightGrey,
                              size: isTablet ? 28.0 : 24.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Scrollable Content
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.all(isTablet ? 24.0 : 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Popular Items Section
                            Text(
                              'Popular ${query}s',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Fixed 2x2 grid with top 4 rated items
                            GridView.count(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.75,
                              padding: EdgeInsets.zero,
                              children: () {
                                final sortedFoods = List<Food>.from(state.popularFood)
                                  ..sort((a, b) => (b.rating).compareTo(a.rating));
                                return sortedFoods.take(4).map(
                                  (food) => PopularFoodItem(
                                    food: food,
                                    onTap: () => context.pushNamed(
                                      'foodDetail',
                                      pathParameters: {'id': food.id},
                                      extra: food,
                                    ),
                                  ),
                                ).toList();
                              }(),
                            ),

                            const SizedBox(height: 24),

                            // Open Restaurants Section
                            const Text(
                              'Open Restaurants',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // List of Restaurants with its own scrolling
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: state.openRestaurants.length,
                              itemBuilder: (context, index) {
                                final restaurant = state.openRestaurants[index];
                                return RestaurantCard(
                                  imageUrl: restaurant.imageUrl,
                                  name: restaurant.name,
                                  categories: restaurant.categories,
                                  rating: restaurant.rating,
                                  deliveryFee: restaurant.deliveryFee,
                                  deliveryTime: restaurant.deliveryTime,
                                  restaurantId: restaurant.id,
                                );
                              },
                            ),

                      
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}