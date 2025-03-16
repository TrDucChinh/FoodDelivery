import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/screens/home/bloc/home/home_bloc.dart';
import 'package:food_delivery_app/screens/home/bloc/greeting/greeting_bloc.dart';

import 'widgets/category_card.dart';
import 'widgets/delivery_header.dart';
import 'widgets/restaurant_cart.dart';
import 'widgets/search_bar.dart';
import '../bloc/home/home_event.dart';
import '../bloc/home/home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is HomeError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  ElevatedButton(
                    onPressed: () {
                      context.read<HomeBloc>().add(RefreshHomeData());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
    
          if (state is HomeLoaded) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final screenWidth = MediaQuery.of(context).size.width;
                final isTablet = screenWidth > 600;
                final horizontalPadding = screenWidth * 0.06;
                final maxContentWidth = isTablet ? 700.0 : 480.0;
                final categoryHeight = screenWidth * 0.4;
    
                final displayedCategories = state.showAllCategories 
                    ? state.categories 
                    : state.categories.take(5).toList();
    
                final displayedRestaurants = state.showAllRestaurants 
                    ? state.restaurants 
                    : state.restaurants.take(5).toList();
    
                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<HomeBloc>().add(RefreshHomeData());
                  },
                  child: SingleChildScrollView(
                    child: Center(
                      child: Container(
                        constraints: BoxConstraints(maxWidth: maxContentWidth),
                        margin: EdgeInsets.symmetric(horizontal: horizontalPadding),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: MediaQuery.of(context).padding.top + 20),
                            const DeliveryHeader(),
                            const SizedBox(height: 24),
                            BlocBuilder<GreetingBloc, GreetingState>(
                              builder: (context, greetingState) {
                                String greeting = '';
                                if (greetingState is GreetingLoaded) {
                                  greeting = greetingState.greeting;
                                }
                                return RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      color: const Color(0xFF1E1D1D),
                                      fontSize: isTablet ? 18 : 16,
                                      fontFamily: 'Sen',
                                      height: 2,
                                    ),
                                    children: [
                                      const TextSpan(text: 'Hey Halal, '),
                                      TextSpan(
                                        text: greeting,
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 16),
                            const CustomSearchBar(),
                            const SizedBox(height: 32),
                            // Categories Header
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'All Categories',
                                  style: TextStyle(
                                    color: const Color(0xFF32343E),
                                    fontSize: isTablet ? 22 : 20,
                                    fontFamily: 'Sen',
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    context.read<HomeBloc>().add(ToggleCategoriesVisibility());
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        state.showAllCategories ? 'Show Less' : 'See All',
                                        style: TextStyle(
                                          color: const Color(0xFF333333),
                                          fontSize: isTablet ? 18 : 16,
                                          letterSpacing: -0.33,
                                        ),
                                      ),
                                      const SizedBox(width: 9),
                                      AnimatedRotation(
                                        turns: state.showAllCategories ? 0.5 : 0,
                                        duration: const Duration(milliseconds: 300),
                                        child: const Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 21),
                            // Categories List
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              height: categoryHeight,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: displayedCategories.length,
                                separatorBuilder: (context, index) => SizedBox(
                                  width: screenWidth * 0.04,
                                ),
                                itemBuilder: (context, index) { 
                                  final category = displayedCategories[index];
                                  return CategoryCard(
                                    imageUrl: category.imageUrl,
                                    title: category.name,
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 38),
                            // Restaurants Header
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Open Restaurants',
                                  style: TextStyle(
                                    color: const Color(0xFF32343E),
                                    fontSize: isTablet ? 22 : 20,
                                    fontFamily: 'Sen',
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    context.read<HomeBloc>().add(ToggleRestaurantsVisibility());
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        state.showAllRestaurants ? 'Show Less' : 'See All',
                                        style: TextStyle(
                                          color: const Color(0xFF333333),
                                          fontSize: isTablet ? 18 : 16,
                                          letterSpacing: -0.33,
                                        ),
                                      ),
                                      const SizedBox(width: 9),
                                      AnimatedRotation(
                                        turns: state.showAllRestaurants ? 0.5 : 0,
                                        duration: const Duration(milliseconds: 300),
                                        child: const Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            // Restaurants List
                            AnimatedSize(
                              duration: const Duration(milliseconds: 300),
                              child: ListView.separated(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: displayedRestaurants.length,
                                separatorBuilder: (context, index) => SizedBox(
                                  height: screenWidth * 0.06,
                                ),
                                itemBuilder: (context, index) {
                                  final restaurant = displayedRestaurants[index];
                                  return RestaurantCard(
                                    imageUrl: restaurant.imageUrl,
                                    name: restaurant.name,
                                    categories: restaurant.categories,
                                    rating: restaurant.rating,
                                    deliveryFee: restaurant.deliveryFee,
                                    deliveryTime: restaurant.deliveryTime,
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: screenWidth * 0.06),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return Container();
        },
      ),
    );
  }
}