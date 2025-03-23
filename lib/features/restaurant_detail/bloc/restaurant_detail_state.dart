abstract class RestaurantDetailState {}

class RestaurantDetailInitial extends RestaurantDetailState {}

class RestaurantDetailLoading extends RestaurantDetailState {}

class RestaurantDetailLoaded extends RestaurantDetailState {
  final String name;
  final String description;
  final double rating;
  final String deliveryType;
  final String deliveryTime;
  final List<String> categories;
  final int selectedCategoryIndex;
  final List<Map<String, dynamic>> menuItems;

  RestaurantDetailLoaded({
    required this.name,
    required this.description,
    required this.rating,
    required this.deliveryType,
    required this.deliveryTime,
    required this.categories,
    required this.selectedCategoryIndex,
    required this.menuItems,
  });

  RestaurantDetailLoaded copyWith({
    String? name,
    String? description,
    double? rating,
    String? deliveryType,
    String? deliveryTime,
    List<String>? categories,
    int? selectedCategoryIndex,
    List<Map<String, dynamic>>? menuItems,
  }) {
    return RestaurantDetailLoaded(
      name: name ?? this.name,
      description: description ?? this.description,
      rating: rating ?? this.rating,
      deliveryType: deliveryType ?? this.deliveryType,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      categories: categories ?? this.categories,
      selectedCategoryIndex: selectedCategoryIndex ?? this.selectedCategoryIndex,
      menuItems: menuItems ?? this.menuItems,
    );
  }
}

class RestaurantDetailError extends RestaurantDetailState {
  final String message;
  RestaurantDetailError(this.message);
} 