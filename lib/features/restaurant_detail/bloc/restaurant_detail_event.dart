abstract class RestaurantDetailEvent {}

class LoadRestaurantDetailsEvent extends RestaurantDetailEvent {
  final String restaurantId;

  LoadRestaurantDetailsEvent({required this.restaurantId});
}

class SelectCategoryEvent extends RestaurantDetailEvent {
  final int categoryIndex;

  SelectCategoryEvent(this.categoryIndex);
}

class AddToCartEvent extends RestaurantDetailEvent {
  final String itemId;

  AddToCartEvent(this.itemId);
} 