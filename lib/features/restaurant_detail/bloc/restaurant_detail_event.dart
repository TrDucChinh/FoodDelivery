abstract class RestaurantDetailEvent {}

class SelectCategoryEvent extends RestaurantDetailEvent {
  final int categoryIndex;
  SelectCategoryEvent(this.categoryIndex);
}

class LoadRestaurantDetailsEvent extends RestaurantDetailEvent {}

class AddToCartEvent extends RestaurantDetailEvent {
  final String itemId;
  AddToCartEvent(this.itemId);
} 