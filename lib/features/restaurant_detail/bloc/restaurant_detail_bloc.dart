import 'package:flutter_bloc/flutter_bloc.dart';
import 'restaurant_detail_event.dart';
import 'restaurant_detail_state.dart';

class RestaurantDetailBloc extends Bloc<RestaurantDetailEvent, RestaurantDetailState> {
  RestaurantDetailBloc() : super(RestaurantDetailInitial()) {
    on<LoadRestaurantDetailsEvent>(_onLoadRestaurantDetails);
    on<SelectCategoryEvent>(_onSelectCategory);
    on<AddToCartEvent>(_onAddToCart);
  }

  Future<void> _onLoadRestaurantDetails(
    LoadRestaurantDetailsEvent event,
    Emitter<RestaurantDetailState> emit,
  ) async {
    emit(RestaurantDetailLoading());
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call
      
      emit(RestaurantDetailLoaded(
        name: 'Spicy Restaurant',
        description: 'Maecenas sed diam eget risus varius blandit sit amet non magna. Integer posuere erat a ante venenatis dapibus posuere velit aliquet.',
        rating: 4.7,
        deliveryType: 'Free',
        deliveryTime: '20 min',
        categories: ['Burger', 'Sandwich', 'Pizza', 'Sanwich'],
        selectedCategoryIndex: 0,
        menuItems: [
          {
            'id': '1',
            'title': 'Burger Ferguson',
            'restaurant': 'Spicy Restaurant',
            'price': '\$40',
          },
          {
            'id': '2',
            'title': "Rockin' Burgers",
            'restaurant': 'Cafecafachino',
            'price': '\$40',
          },
        ],
      ),);
    } catch (e) {
      emit(RestaurantDetailError(e.toString()));
    }
  }

  void _onSelectCategory(
    SelectCategoryEvent event,
    Emitter<RestaurantDetailState> emit,
  ) {
    if (state is RestaurantDetailLoaded) {
      final currentState = state as RestaurantDetailLoaded;
      emit(currentState.copyWith(selectedCategoryIndex: event.categoryIndex));
    }
  }

  Future<void> _onAddToCart(
    AddToCartEvent event,
    Emitter<RestaurantDetailState> emit,
  ) async {
    // TODO: Implement add to cart functionality
    // This would typically involve updating a cart state or making an API call
  }
} 