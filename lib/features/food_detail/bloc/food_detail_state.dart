import 'package:equatable/equatable.dart';
import '../../../models/food.dart';

abstract class FoodDetailState extends Equatable {
  const FoodDetailState();

  @override
  List<Object?> get props => [];
}

class FoodDetailInitial extends FoodDetailState {}

class FoodDetailLoading extends FoodDetailState {}

class FoodDetailError extends FoodDetailState {
  final String message;
  final String foodId;

  const FoodDetailError({
    required this.message,
    required this.foodId,
  });

  @override
  List<Object?> get props => [message, foodId];
}

class FoodDetailLoaded extends FoodDetailState {
  final Food food;
  final int quantity;
  final String selectedSize;
  final bool isAddedToCart;

  const FoodDetailLoaded({
    required this.food,
    this.quantity = 1,
    this.selectedSize = '14"',
    this.isAddedToCart = false,
  });

  FoodDetailLoaded copyWith({
    Food? food,
    int? quantity,
    String? selectedSize,
    bool? isAddedToCart,
  }) {
    return FoodDetailLoaded(
      food: food ?? this.food,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      isAddedToCart: isAddedToCart ?? this.isAddedToCart,
    );
  }

  @override
  List<Object?> get props => [food, quantity, selectedSize, isAddedToCart];
} 