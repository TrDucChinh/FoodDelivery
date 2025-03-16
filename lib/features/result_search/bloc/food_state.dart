import 'package:equatable/equatable.dart';
import 'package:food_delivery_app/models/food.dart';
import '../../../models/restaurant.dart';

abstract class FoodState extends Equatable {
  const FoodState();

  @override
  List<Object> get props => [];
}

class FoodInitial extends FoodState {}

class FoodLoading extends FoodState {}

class FoodLoaded extends FoodState {
  final List<Food> popularFood;
  final List<Restaurant> openRestaurants;

  const FoodLoaded({
    required this.popularFood,
    required this.openRestaurants,
  });

  @override
  List<Object> get props => [popularFood, openRestaurants];
}

class FoodError extends FoodState {
  final String message;

  const FoodError(this.message);

  @override
  List<Object> get props => [message];
}