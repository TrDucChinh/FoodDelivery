import 'package:equatable/equatable.dart';
import 'package:food_delivery_app/models/category.dart';
import 'package:food_delivery_app/models/restaurant.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Category> categories;
  final List<Restaurant> restaurants;
  final bool showAllCategories;
  final bool showAllRestaurants;
  final Map<String, dynamic> userData;

  const HomeLoaded({
    required this.categories,
    required this.restaurants,
    this.showAllCategories = false,
    this.showAllRestaurants = false,
    required this.userData,
  });

  HomeLoaded copyWith({
    List<Category>? categories,
    List<Restaurant>? restaurants,
    bool? showAllCategories,
    bool? showAllRestaurants,
    Map<String, dynamic>? userData,
  }) {
    return HomeLoaded(
      categories: categories ?? this.categories,
      restaurants: restaurants ?? this.restaurants,
      showAllCategories: showAllCategories ?? this.showAllCategories,
      showAllRestaurants: showAllRestaurants ?? this.showAllRestaurants,
      userData: userData ?? this.userData,
    );
  }

  @override
  List<Object> get props => [categories, restaurants, showAllCategories, showAllRestaurants, userData];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}