import 'package:equatable/equatable.dart';
import '../../../../models/cart_item_model.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartError extends CartState {
  final String message;

  const CartError({required this.message});

  @override
  List<Object?> get props => [message];
}

class CartLoaded extends CartState {
  final List<CartItem> items;
  final String deliveryAddress;

  const CartLoaded({
    required this.items,
    required this.deliveryAddress,
  });

  double get total => items.fold(0, (sum, item) => sum + item.total);

  @override
  List<Object?> get props => [items, deliveryAddress];
}