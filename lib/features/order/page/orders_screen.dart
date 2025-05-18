import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/features/order/page/bloc/order_bloc.dart';
import 'package:food_delivery_app/features/order/page/bloc/order_event.dart';
import 'package:food_delivery_app/features/order/page/bloc/order_state.dart';
import 'package:food_delivery_app/features/order/page/widgets/order_item.dart';
import 'package:food_delivery_app/features/order/page/widgets/orders_appbar.dart';
import 'package:food_delivery_app/core/theme/app_color.dart';


class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<OrderBloc>()..add(OrderStarted()),
      child: const OrdersScreenView(),
    );
  }
}

class OrdersScreenView extends StatelessWidget {
  const OrdersScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width > 640
                ? AppSpacing.screenPadding
                : AppSpacing.screenPaddingSmall,
          ),
          child: Column(
            children: [
              const OrdersAppBar(),
              Expanded(
                child: BlocBuilder<OrderBloc, OrderState>(
                  builder: (context, state) {
                    if (state is OrderLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (state is OrderError) {
                      return Center(
                        child: Text(state.message),
                      );
                    }

                    if (state is OrderLoaded) {
                      print('Orders loaded: ${state.orders.length}'); // Debug print
                      if (state.orders.isEmpty) {
                        return const Center(
                          child: Text('No orders yet'),
                        );
                      }

                      return ListView.builder(
                        itemCount: state.orders.length,
                        itemBuilder: (context, index) {
                          final order = state.orders[index];
                          print('Order $index: ${order.toJson()}'); // Debug print
                          return Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.itemSpacing),
                            child: OrderItem(
                              restaurantName: order.restaurantName,
                              orderNumber: order.orderNumber,
                              price: order.price,
                              date: order.date,
                              itemCount: order.itemCount,
                              status: order.status,
                            ),
                          );
                        },
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}