import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../repositories/restaurant_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final RestaurantRepository repository;

  HomeBloc({required this.repository}) : super(HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<RefreshHomeData>(_onRefreshHomeData);
    on<ToggleCategoriesVisibility>(_onToggleCategoriesVisibility);
    on<ToggleRestaurantsVisibility>(_onToggleRestaurantsVisibility);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    try {
      emit(HomeLoading());
      final categories = await repository.getCategories();
      final restaurants = await repository.getRestaurants();
      emit(
        HomeLoaded(
          categories: categories,
          restaurants: restaurants,
        ),
      );
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onRefreshHomeData(
    RefreshHomeData event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final categories = await repository.getCategories();
      final restaurants = await repository.getRestaurants();
      if (state is HomeLoaded) {
        final currentState = state as HomeLoaded;
        emit(currentState.copyWith(
          categories: categories,
          restaurants: restaurants,
        ),);
      } else {
        emit(HomeLoaded(categories: categories, restaurants: restaurants));
      }
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void _onToggleCategoriesVisibility(ToggleCategoriesVisibility event, Emitter<HomeState> emit) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(currentState.copyWith(
        showAllCategories: !currentState.showAllCategories,
      ),);
    }
  }

  void _onToggleRestaurantsVisibility(ToggleRestaurantsVisibility event, Emitter<HomeState> emit) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(currentState.copyWith(
        showAllRestaurants: !currentState.showAllRestaurants,
      ),);
    }
  }
}
