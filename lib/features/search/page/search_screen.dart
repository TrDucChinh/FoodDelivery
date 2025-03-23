import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_delivery_app/core/routes/app_routers.dart';
import 'package:food_delivery_app/features/cart/page/bloc/cart_bloc.dart';
import 'package:food_delivery_app/features/cart/page/bloc/cart_state.dart';
import 'package:go_router/go_router.dart';
import '../../../common/helpers/app_status_bar.dart';
import '../../../core/theme/app_color.dart';
import '../bloc/search_bloc.dart';
import '../bloc/search_event.dart';
import '../bloc/search_state.dart';

import 'widgets/food_card.dart';
import 'widgets/recent_keyword_chip.dart';
import 'widgets/restaurant_item.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc(
        searchRepository: context.read(),
      )..add(LoadInitialData()),
      child: const SearchScreenContent(),
    );
  }
}

class SearchScreenContent extends StatelessWidget {
  const SearchScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    AppStatusBar.instance.setLightStatusBar();
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final isLargeTablet = screenWidth > 900;

    final headerFontSize = isLargeTablet ? 24.0 : (isTablet ? 22.0 : 20.0);
    final contentFontSize = isLargeTablet ? 18.0 : (isTablet ? 16.0 : 14.0);
    final titleFontSize = isLargeTablet ? 20.0 : (isTablet ? 18.0 : 16.0);
    final iconSize = isTablet ? 48.0 : 40.0;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.all(isTablet ? 24.0 : 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Back Button
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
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
                      // Title
                      Text(
                        'Search',
                        style: TextStyle(
                          color: AppColors.textColor,
                          fontSize: headerFontSize,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Sen',
                        ),
                      ),
                      // Cart Icon
                      InkWell(
                        onTap: () => context.push(RoutersPath.cart),
                        borderRadius: BorderRadius.circular(iconSize / 2),
                        child: Container(
                          width: iconSize,
                          height: iconSize,
                          decoration: BoxDecoration(
                            color: const Color(0xFF181C2E),
                            shape: BoxShape.circle,
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: SvgPicture.asset(
                                  'assets/icons/Cart.svg',
                                  colorFilter: const ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
                                  width: isTablet ? 24.0 : 20.0,
                                  height: isTablet ? 24.0 : 20.0,
                                ),
                              ),
                              BlocBuilder<CartBloc, CartState>(
                                builder: (context, state) {
                                  if (state is CartLoaded && state.items.isNotEmpty) {
                                    return Positioned(
                                      top: 0,
                                      right: 0,
                                      child: Container(
                                        width: isTablet ? 22.0 : 18.0,
                                        height: isTablet ? 22.0 : 18.0,
                                        decoration: const BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            state.items.length.toString(),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: isTablet ? 14 : 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: isTablet ? 24.0 : 20.0),

                  // Search Input
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isTablet ? 16.0 : 12.0,
                      vertical: isTablet ? 16.0 : 12.0,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F4F6),
                      borderRadius:
                          BorderRadius.circular(isTablet ? 16.0 : 12.0),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search,
                          color: const Color(0xFF6B7280),
                          size: isTablet ? 28.0 : 24.0,
                        ),
                        SizedBox(width: isTablet ? 12.0 : 10.0),
                        Expanded(
                          child: TextField(
                            onChanged: (query) {
                              context
                                  .read<SearchBloc>()
                                  .add(SearchQueryChanged(query));
                            },
                            onSubmitted: (query) {
                              if (query.isNotEmpty) {
                                context
                                    .read<SearchBloc>()
                                    .add(SearchQueryChanged(query));
                              }
                            },
                            style: TextStyle(
                              fontSize: contentFontSize,
                              fontFamily: 'Inter',
                            ),
                            decoration: InputDecoration(
                              hintText: 'Pizza',
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                fontSize: contentFontSize,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: isTablet ? 28.0 : 24.0),

                  if (state.isLoading)
                    const Center(child: CircularProgressIndicator())
                  else ...[
                    // Recent Keywords
                    Text(
                      'Recent Keywords',
                      style: TextStyle(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                      ),
                    ),
                    SizedBox(height: isTablet ? 20.0 : 16.0),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: state.recentKeywords
                            .map(
                              (keyword) => Padding(
                                padding: EdgeInsets.only(
                                  right: isTablet ? 12.0 : 10.0,
                                ),
                                child: RecentKeywordChip(
                                  text: keyword,
                                  fontSize: contentFontSize,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    SizedBox(height: isTablet ? 28.0 : 24.0),

                    // Suggested Restaurants
                    Text(
                      'Suggested Restaurants',
                      style: TextStyle(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                      ),
                    ),
                    SizedBox(height: isTablet ? 20.0 : 16.0),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.suggestedRestaurants.length,
                      separatorBuilder: (context, index) => Divider(
                        height: 1,
                        thickness: 1,
                        color: const Color(0xFFE5E7EB).withOpacity(0.5),
                        indent: isTablet ? 20.0 : 16.0,
                        endIndent: isTablet ? 20.0 : 16.0,
                      ),
                      itemBuilder: (context, index) {
                        final restaurant = state.suggestedRestaurants[index];
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isTablet ? 20.0 : 16.0,
                            vertical: isTablet ? 16.0 : 12.0,
                          ),
                          child: RestaurantItem(
                            fontSize: contentFontSize,
                            name: restaurant.name,
                            rating: restaurant.rating,
                          ),
                        );
                      },
                    ),

                    SizedBox(height: isTablet ? 28.0 : 24.0),

                    // Popular Fast Food
                    Text(
                      'Popular Fast Food',
                      style: TextStyle(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                      ),
                    ),
                    SizedBox(height: isTablet ? 20.0 : 16.0),
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: isTablet ? 3 : 2,
                        crossAxisSpacing: isTablet ? 20.0 : 16.0,
                        children: state.popularFoodItems
                            .map(
                              (food) => FoodCard(
                                fontSize: contentFontSize,
                                title: food.name,
                                restaurant: food.restaurant,
                                onTap: () => context.pushNamed(
                                  'foodDetail',
                                  pathParameters: {'id': food.id},
                                  extra: food,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
