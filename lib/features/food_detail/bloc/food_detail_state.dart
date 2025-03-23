import 'package:food_delivery_app/models/food.dart';

abstract class FoodDetailState {}

class FoodDetailInitial extends FoodDetailState {}

class FoodDetailLoading extends FoodDetailState {}

class FoodDetailLoaded extends FoodDetailState {
  final Food food;
  final int quantity;
  
  FoodDetailLoaded({
    required this.food,
    this.quantity = 1,
  });

  FoodDetailLoaded copyWith({
    Food? food,
    int? quantity,
  }) {
    return FoodDetailLoaded(
      food: food ?? this.food,
      quantity: quantity ?? this.quantity,
    );
  }
}

class FoodDetailError extends FoodDetailState {
  final String message;
  final String foodId;
  
  FoodDetailError({
    required this.message,
    required this.foodId,
  });
} 