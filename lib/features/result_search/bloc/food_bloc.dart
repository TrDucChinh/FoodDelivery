import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/food_repository.dart';
import 'food_event.dart';
import 'food_state.dart';

class FoodBloc extends Bloc<FoodEvent, FoodState> {
  final FoodRepository repository;

  FoodBloc({required this.repository}) : super(FoodInitial()) {
    on<LoadFood>(_onLoadFood);
    on<RefreshFood>(_onRefreshFood);
    on<SearchFood>(_onSearchFood);
    on<LoadFoodByCategory>(_onLoadFoodByCategory);
  }

  Future<void> _onLoadFood(
    LoadFood event,
    Emitter<FoodState> emit,
  ) async {
    emit(FoodLoading());
    try {
      final foods = await repository.getPopularFoods();
      final restaurants = await repository.getOpenRestaurants();
      emit(
        FoodLoaded(
          popularFood: foods,
          openRestaurants: restaurants,
        ),
      );
    } catch (e) {
      emit(FoodError(e.toString()));
    }
  }

  Future<void> _onRefreshFood(
    RefreshFood event,
    Emitter<FoodState> emit,
  ) async {
    try {
      final foods = await repository.getPopularFoods();
      final restaurants = await repository.getOpenRestaurants();
      emit(
        FoodLoaded(
          popularFood: foods,
          openRestaurants: restaurants,
        ),
      );
    } catch (e) {
      emit(FoodError(e.toString()));
    }
  }

  Future<void> _onSearchFood(
    SearchFood event,
    Emitter<FoodState> emit,
  ) async {
    emit(FoodLoading());
    try {
      final foods = await repository.searchFoods(event.keyword);
      final restaurants = await repository.searchRestaurants(event.keyword);
      emit(
        FoodLoaded(
          popularFood: foods,
          openRestaurants: restaurants,
        ),
      );
    } catch (e) {
      emit(FoodError(e.toString()));
    }
  }

  Future<void> _onLoadFoodByCategory(
    LoadFoodByCategory event,
    Emitter<FoodState> emit,
  ) async {
    emit(FoodLoading());
    try {
      final foods = await repository.getFoodsByCategory(event.category);
      final restaurants = await repository.getOpenRestaurantsByCategory(event.category);
      emit(
        FoodLoaded(
          popularFood: foods,
          openRestaurants: restaurants,
        ),
      );
    } catch (e) {
      emit(FoodError(e.toString()));
    }
  }
}
