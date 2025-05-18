import 'package:equatable/equatable.dart';

abstract class FoodEvent extends Equatable {
  const FoodEvent();

  @override
  List<Object> get props => [];
}

class LoadFood extends FoodEvent {}

class LoadFoodByCategory extends FoodEvent {
  final String category;
  
  const LoadFoodByCategory(this.category);

  @override
  List<Object> get props => [category];
}

class RefreshFood extends FoodEvent {}

class SearchFood extends FoodEvent {
  final String keyword;
  
  const SearchFood(this.keyword);

  @override
  List<Object> get props => [keyword];
}