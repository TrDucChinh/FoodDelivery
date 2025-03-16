import 'package:equatable/equatable.dart';

import '../../../models/restaurant.dart';

class SearchState extends Equatable {
  final String searchQuery;
  final List<String> recentKeywords;
  final List<Restaurant> suggestedRestaurants;
  final List<FoodItem> popularFoodItems;
  final bool isLoading;
  final String? error;

  const SearchState({
    this.searchQuery = '',
    this.recentKeywords = const [],
    this.suggestedRestaurants = const [],
    this.popularFoodItems = const [],
    this.isLoading = false,
    this.error,
  });

  SearchState copyWith({
    String? searchQuery,
    List<String>? recentKeywords,
    List<Restaurant>? suggestedRestaurants,
    List<FoodItem>? popularFoodItems,
    bool? isLoading,
    String? error,
  }) {
    return SearchState(
      searchQuery: searchQuery ?? this.searchQuery,
      recentKeywords: recentKeywords ?? this.recentKeywords,
      suggestedRestaurants: suggestedRestaurants ?? this.suggestedRestaurants,
      popularFoodItems: popularFoodItems ?? this.popularFoodItems,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        searchQuery,
        recentKeywords,
        suggestedRestaurants,
        popularFoodItems,
        isLoading,
        error,
      ];
}



class FoodItem {
  final String title;
  final String restaurant;
  final String imageUrl;

  const FoodItem({
    required this.title,
    required this.restaurant,
    required this.imageUrl,
  });

  List<Object?> get props => [
        title,
        restaurant,
        imageUrl,
      ];

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FoodItem &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          restaurant == other.restaurant &&
          imageUrl == other.imageUrl;

  @override
  int get hashCode => title.hashCode ^ restaurant.hashCode ^ imageUrl.hashCode;
}