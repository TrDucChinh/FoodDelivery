import '../../../models/food.dart';

abstract class FoodDetailEvent {}

class LoadFoodDetail extends FoodDetailEvent {
  final String foodId;

  LoadFoodDetail(this.foodId);
}

class LoadFoodDetailWithData extends FoodDetailEvent {
  final Food food;

  LoadFoodDetailWithData(this.food);
}

class UpdateQuantity extends FoodDetailEvent {
  final String foodId;
  final int quantity;
  final String? selectedSize;

  UpdateQuantity(
    this.foodId,
    this.quantity, {
    this.selectedSize,
  });
}

class AddToCart extends FoodDetailEvent {
  final String foodId;

  AddToCart(this.foodId);
} 