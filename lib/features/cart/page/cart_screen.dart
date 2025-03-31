import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/core/theme/app_color.dart';
import 'package:food_delivery_app/core/theme/text_styles.dart';
import 'package:food_delivery_app/features/cart/page/bloc/cart_bloc.dart';
import 'package:food_delivery_app/features/cart/page/bloc/cart_event.dart';
import 'package:food_delivery_app/features/cart/page/bloc/cart_state.dart';
import 'package:food_delivery_app/features/cart/page/widgets/cart_item.dart';
import 'package:food_delivery_app/features/order/page/bloc/order_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routers.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<CartBloc>()..add(CartStarted()),
      child: const CartScreenView(),
    );
  }
}

class CartScreenView extends StatefulWidget {
  const CartScreenView({super.key});

  @override
  State<CartScreenView> createState() => _CartScreenViewState();
}

class _CartScreenViewState extends State<CartScreenView> {
  bool _isEditMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (state is CartError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Error: ${state.message}',
                      style: const TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CartBloc>().add(CartStarted());
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is CartLoaded) {
              if (state.items.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
                        size: 64,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Your cart is empty',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Continue Shopping',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.chevron_left,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text('Cart', style: AppTextStyles.titleCart),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _isEditMode = !_isEditMode;
                            });
                          },
                          child: Text(
                            _isEditMode ? 'DONE' : 'EDIT ITEMS',
                            style: AppTextStyles.editButton.copyWith(
                              color: _isEditMode
                                  ? Colors.green
                                  : AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Cart Items
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: ListView.builder(
                        itemCount: state.items.length,
                        itemBuilder: (context, index) {
                          final item = state.items[index];
                          return CartWidget(
                            item: item,
                            isEditMode: _isEditMode,
                            onIncrement: () => context.read<CartBloc>().add(
                                  CartItemIncremented(item.id),
                                ),
                            onDecrement: () => context.read<CartBloc>().add(
                                  CartItemDecremented(item.id),
                                ),
                            onDelete: () => context.read<CartBloc>().add(
                                  CartItemRemoved(item.id),
                                ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Bottom Section
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        // Delivery Address
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'DELIVERY ADDRESS',
                              style: AppTextStyles.sectionTitle,
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: const Text(
                                'EDIT',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 14,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.lightGrey,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            state.deliveryAddress,
                            style: AppTextStyles.address,
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Total
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Text(
                                  'TOTAL:',
                                  style: AppTextStyles.sectionTitle,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  '\$${state.total.toStringAsFixed(0)}',
                                  style: AppTextStyles.total,
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: Row(
                                children: const [
                                  Text(
                                    'Breakdown',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 14,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(
                                    Icons.chevron_right,
                                    color: AppColors.primary,
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        GestureDetector(
                          onTap: () async {
                            if (context.mounted) {
                              if (context.mounted) {
                                context.push(RoutersPath.finishOrder);
                              }
                              context.read<CartBloc>().add(
                                CartOrderPlaced(context.read<OrderBloc>()),
                              );
                  
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'PLACE ORDER',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.placeOrder,
                            ),
                          ),
                        ),
                      ],
                    ),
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
}
