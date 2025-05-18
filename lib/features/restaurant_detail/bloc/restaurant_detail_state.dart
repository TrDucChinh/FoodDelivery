import '../../../models/restaurant.dart';

abstract class RestaurantDetailState {}

class RestaurantDetailInitial extends RestaurantDetailState {}

class RestaurantDetailLoading extends RestaurantDetailState {}

class RestaurantDetailLoaded extends RestaurantDetailState {
  final String id;
  final String name;
  final String imageUrl;
  final List<String> categories;
  final double rating;
  final String deliveryFee;
  final String deliveryTime;
  final String description;
  final int selectedCategoryIndex;
  final List<Map<String, dynamic>> menuItems;

  RestaurantDetailLoaded({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.categories,
    required this.rating,
    required this.deliveryFee,
    required this.deliveryTime,
    required this.description,
    required this.selectedCategoryIndex,
    required this.menuItems,
  });

  factory RestaurantDetailLoaded.initial() {
    return RestaurantDetailLoaded(
      id: '',
      name: '',
      imageUrl: '',
      categories: [],
      rating: 0.0,
      deliveryFee: '',
      deliveryTime: '',
      description: '',
      selectedCategoryIndex: 0,
      menuItems: [],
    );
  }

  RestaurantDetailLoaded copyWith({
    String? id,
    String? name,
    String? imageUrl,
    List<String>? categories,
    double? rating,
    String? deliveryFee,
    String? deliveryTime,
    String? description,
    int? selectedCategoryIndex,
    List<Map<String, dynamic>>? menuItems,
  }) {
    return RestaurantDetailLoaded(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      categories: categories ?? this.categories,
      rating: rating ?? this.rating,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      description: description ?? this.description,
      selectedCategoryIndex: selectedCategoryIndex ?? this.selectedCategoryIndex,
      menuItems: menuItems ?? this.menuItems,
    );
  }

  Restaurant toRestaurant() {
    return Restaurant(
      id: id,
      name: name,
      imageUrl: imageUrl,
      categories: categories,
      rating: rating,
      deliveryFee: deliveryFee,
      deliveryTime: deliveryTime,
      description: description,
    );
  }
}

class RestaurantDetailError extends RestaurantDetailState {
  final String message;
  RestaurantDetailError(this.message);
} 