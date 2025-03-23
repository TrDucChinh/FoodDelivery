abstract class FoodDetailEvent {}

class LoadFoodDetail extends FoodDetailEvent {
  final String foodId;

  LoadFoodDetail(this.foodId);
}

class UpdateQuantity extends FoodDetailEvent {
  final String foodId;
  final int quantity;

  UpdateQuantity(this.foodId, this.quantity);
}

class AddToCart extends FoodDetailEvent {
  final String foodId;

  AddToCart(this.foodId);
} 