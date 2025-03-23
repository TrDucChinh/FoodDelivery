import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_color.dart';
import '../bloc/food_detail_bloc.dart';
import '../bloc/food_detail_event.dart';
import '../bloc/food_detail_state.dart';
import '../page/widgets/cart_section.dart';
import '../page/widgets/ingredient_item.dart';
import '../../../models/food.dart';

class FoodDetailScreen extends StatefulWidget {
  final String foodId;
  const FoodDetailScreen({super.key, required this.foodId});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Load food details when screen is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FoodDetailBloc>().add(LoadFoodDetail(widget.foodId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<FoodDetailBloc, FoodDetailState>(
        listener: (context, state) {
          if (state is FoodDetailLoaded && state.isAddedToCart) {
            // Show success message
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Added to cart successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            // Navigate back
            context.pop();
          }
        },
        builder: (context, state) {
          if (state is FoodDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FoodDetailError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.message}'),
                  ElevatedButton(
                    onPressed: () {
                      context.read<FoodDetailBloc>().add(LoadFoodDetail(state.foodId));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is FoodDetailLoaded) {
            final food = state.food;
            return Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    _buildAppBar(context, food),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food.name,
                              style: const TextStyle(
                                color: AppColors.darkGrey,
                                fontFamily: 'Sen',
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 7),
                            _buildLocationRow(context, food),
                            const SizedBox(height: 21),
                            _buildInfoRow(context, food),
                            const SizedBox(height: 19),
                            _buildDescription(context, food),
                            const SizedBox(height: 30),
                            _buildSizeSelector(context, state),
                            const SizedBox(height: 30),
                            _buildIngredientsSection(context, food),
                            const SizedBox(height: 184), // Space for cart section
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: CartSection(
                    price: food.price,
                    quantity: state.quantity,
                    onQuantityChanged: (value) {
                      context.read<FoodDetailBloc>().add(
                        UpdateQuantity(food.id, value),
                      );
                    },
                    onAddToCart: () {
                      context.read<FoodDetailBloc>().add(
                        AddToCart(food.id),
                      );
                    },
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, Food food) {
    return SliverAppBar(
      expandedHeight: 321,
      pinned: true,
      backgroundColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF98A8B8),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Image.network(
            food.imageUrl,
            fit: BoxFit.cover,
          ),
        ),
      ),
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.darkGrey),
            onPressed: () => context.pop(),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.favorite, color: AppColors.primary),
              onPressed: () {},
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationRow(BuildContext context, Food food) {
    return Row(
      children: [
        const Icon(Icons.location_on, size: 22),
        const SizedBox(width: 11),
        Text(
          food.restaurant,
          style: const TextStyle(
            color: AppColors.darkGrey,
            fontFamily: 'Sen',
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(BuildContext context, Food food) {
    return Row(
      children: [
        _buildInfoItem(icon: Icons.star, text: food.rating.toString()),
        const SizedBox(width: 36),
        _buildInfoItem(icon: Icons.local_shipping, text: 'Free'),
        const SizedBox(width: 36),
        _buildInfoItem(icon: Icons.timer, text: '20 min'),
      ],
    );
  }

  Widget _buildInfoItem({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.darkGrey,
            fontFamily: 'Sen',
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context, Food food) {
    return Text(
      food.description,
      style: const TextStyle(
        color: AppColors.darkGrey,
        fontFamily: 'Sen',
        fontSize: 14,
        height: 1.7,
      ),
    );
  }

  Widget _buildSizeSelector(BuildContext context, FoodDetailLoaded state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Size:',
          style: TextStyle(
            color: AppColors.darkGrey,
            fontFamily: 'Sen',
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _buildSizeOption('10"', state),
            const SizedBox(width: 10),
            _buildSizeOption('14"', state),
            const SizedBox(width: 10),
            _buildSizeOption('16"', state),
          ],
        ),
      ],
    );
  }

  Widget _buildSizeOption(String size, FoodDetailLoaded state) {
    final isSelected = state.selectedSize == size;
    return GestureDetector(
      onTap: () {
        context.read<FoodDetailBloc>().add(
          UpdateQuantity(
            state.food.id,
            state.quantity,
            selectedSize: size,
          ),
        );
      },
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.lightGrey,
          borderRadius: BorderRadius.circular(110),
        ),
        child: Center(
          child: Text(
            size,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.darkGrey,
              fontFamily: 'Sen',
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIngredientsSection(BuildContext context, Food food) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'INGREDIENTS',
          style: TextStyle(
            color: AppColors.darkGrey,
            fontFamily: 'Sen',
            fontSize: 13,
            letterSpacing: 0.26,
          ),
        ),
        const SizedBox(height: 20),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 5,
          mainAxisSpacing: 19,
          crossAxisSpacing: 19,
          children: List.generate(
            food.ingredients.length,
            (index) => IngredientItem(
              name: food.ingredients[index],
            ),
          ),
        ),
      ],
    );
  }
}