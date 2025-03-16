import 'package:equatable/equatable.dart';

import '../../../models/food.dart';
import '../../../models/restaurant.dart';

class SearchState extends Equatable {
  final String searchQuery;
  final List<String> recentKeywords;
  final List<Restaurant> suggestedRestaurants;
  final List<Food> popularFoodItems;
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
    List<Food>? popularFoodItems,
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


