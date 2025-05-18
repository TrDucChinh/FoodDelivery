import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_color.dart';
import '../../../models/food.dart';
import '../bloc/restaurant_detail_bloc.dart';
import '../bloc/restaurant_detail_event.dart';
import '../bloc/restaurant_detail_state.dart';
import '../page/widgets/category_item.dart';
import '../page/widgets/menu_item_card.dart';

class RestaurantViewScreen extends StatelessWidget {
  const RestaurantViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final isLargeTablet = screenWidth > 900;

    // Responsive dimensions
    final horizontalPadding = screenWidth * (isTablet ? 0.08 : 0.06);
    final maxContentWidth = isLargeTablet ? 900.0 : (isTablet ? 700.0 : 480.0);
    final imageHeight = isLargeTablet ? 300.0 : (isTablet ? 250.0 : 200.0);
    final iconSize = isTablet ? 48.0 : 40.0;
    final headerFontSize = isLargeTablet ? 24.0 : (isTablet ? 22.0 : 20.0);
    final contentFontSize = isLargeTablet ? 18.0 : (isTablet ? 16.0 : 14.0);
    final titleFontSize = isLargeTablet ? 20.0 : (isTablet ? 18.0 : 16.0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<RestaurantDetailBloc, RestaurantDetailState>(
          builder: (context, state) {
            if (state is RestaurantDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is RestaurantDetailError) {
              return Center(child: Text(state.message));
            }

            if (state is RestaurantDetailLoaded) {
              // Filter menu items based on selected category
              final selectedCategory = state.categories[state.selectedCategoryIndex];
              final filteredMenuItems = state.menuItems.where((item) => 
                item['category'] == selectedCategory,
              ).toList();

              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      constraints: BoxConstraints(maxWidth: maxContentWidth),
                      margin: EdgeInsets.symmetric(horizontal: horizontalPadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).padding.top +
                                (isTablet ? 30 : 20),
                          ),
                          // App Bar
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildCircularButton(
                                Icons.chevron_left,
                                () => context.pop(),
                                iconSize,
                              ),
                              Text(
                                'Restaurant View',
                                style: TextStyle(
                                  fontSize: headerFontSize,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              _buildCircularButton(
                                Icons.more_horiz,
                                null,
                                iconSize,
                              ),
                            ],
                          ),
                          SizedBox(height: screenWidth * 0.05),

                          // Restaurant Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(isTablet ? 20 : 15),
                            child: Image.network(
                              state.imageUrl,
                              height: imageHeight,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: screenWidth * 0.05),

                          // Restaurant Info
                          Text(
                            state.name,
                            style: TextStyle(
                              fontSize: headerFontSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: screenWidth * 0.02),
                          Text(
                            state.description,
                            style: TextStyle(
                              fontSize: contentFontSize,
                              color: AppColors.textColor.withOpacity(0.7),
                            ),
                          ),
                          SizedBox(height: screenWidth * 0.05),

                          // Restaurant Stats
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildStat(
                                Icons.star,
                                state.rating.toString(),
                                contentFontSize,
                              ),
                              _buildStat(
                                Icons.local_shipping,
                                state.deliveryFee,
                                contentFontSize,
                              ),
                              _buildStat(
                                Icons.access_time,
                                state.deliveryTime,
                                contentFontSize,
                              ),
                            ],
                          ),
                          SizedBox(height: screenWidth * 0.08),

                          // Categories
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: List.generate(
                                state.categories.length,
                                (index) => Padding(
                                  padding: EdgeInsets.only(
                                    right: isTablet ? 15 : 10,
                                  ),
                                  child: CategoryChip(
                                    label: state.categories[index],
                                    isSelected: state.selectedCategoryIndex == index,
                                    onTap: () => context
                                        .read<RestaurantDetailBloc>()
                                        .add(SelectCategoryEvent(index)),
                                    fontSize: contentFontSize,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: screenWidth * 0.08),

                          // Section Title with filtered count
                          Text(
                            '$selectedCategory (${filteredMenuItems.length})',
                            style: TextStyle(
                              fontSize: titleFontSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: screenWidth * 0.05),
                        ],
                      ),
                    ),
                  ),
                  // Menu Items Grid with filtered items
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    sliver: SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isTablet ? 3 : 2,
                        mainAxisSpacing: isTablet ? 20 : 16,
                        crossAxisSpacing: isTablet ? 20 : 16,
                        childAspectRatio: isTablet ? 0.8 : 0.75,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => MenuItemCard(
                          imageUrl: filteredMenuItems[index]['imageUrl'] ?? '',
                          title: filteredMenuItems[index]['title'],
                          restaurant: filteredMenuItems[index]['restaurant'],
                          price: filteredMenuItems[index]['price'],
                          onAddTap: () => context
                              .read<RestaurantDetailBloc>()
                              .add(AddToCartEvent(filteredMenuItems[index]['id'])),
                          onTap: () {
                            final menuItem = filteredMenuItems[index];
                            context.pushNamed(
                              'foodDetail',
                              pathParameters: {'id': menuItem['id']},
                              extra: Food(
                                id: menuItem['id'].toString(),
                                name: menuItem['title'],
                                restaurant: menuItem['restaurant'],
                                price: double.parse(menuItem['price']
                                    .toString()
                                    .replaceAll(RegExp(r'[^0-9.]'), ''),),
                                imageUrl: menuItem['imageUrl'] ?? '',
                                rating: menuItem['rating'] ?? 0.0,
                                description: menuItem['description'] ?? '',
                                category: menuItem['category'] ?? 'Food',
                              ),
                            );
                          },
                          fontSize: contentFontSize,
                        ),
                        childCount: filteredMenuItems.length,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(height: screenWidth * 0.1),
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildCircularButton(IconData icon, VoidCallback? onTap, double size) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: AppColors.gray,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: size * 0.5),
      ),
    );
  }

  Widget _buildStat(IconData icon, String text, double fontSize) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: fontSize * 1.2),
        SizedBox(width: fontSize * 0.3),
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            color: AppColors.textColor,
          ),
        ),
      ],
    );
  }
}
