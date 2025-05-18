import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/cart_item_model.dart';
import '../data/food_detail_repository.dart';
import 'food_detail_event.dart';
import 'food_detail_state.dart';

class FoodDetailBloc extends Bloc<FoodDetailEvent, FoodDetailState> {
  final FoodDetailRepository repository;

  FoodDetailBloc({required this.repository}) : super(FoodDetailInitial()) {
    on<LoadFoodDetail>(_onLoadFoodDetail);
    on<LoadFoodDetailWithData>(_onLoadFoodDetailWithData);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<AddToCart>(_onAddToCart);
  }

  Future<void> _onLoadFoodDetail(
    LoadFoodDetail event,
    Emitter<FoodDetailState> emit,
  ) async {
    try {
      emit(FoodDetailLoading());
      final food = await repository.getFoodDetail(event.foodId);
      emit(
        FoodDetailLoaded(
          food: food,
          quantity: 1,
          selectedSize: '14"',
        ),
      );
    } catch (e) {
      emit(
        FoodDetailError(
          message: e.toString(),
          foodId: event.foodId,
        ),
      );
    }
  }

  void _onLoadFoodDetailWithData(
    LoadFoodDetailWithData event,
    Emitter<FoodDetailState> emit,
  ) {
    emit(
      FoodDetailLoaded(
        food: event.food,
        quantity: 1,
        selectedSize: '14"',
      ),
    );
  }

  void _onUpdateQuantity(
    UpdateQuantity event,
    Emitter<FoodDetailState> emit,
  ) {
    if (state is FoodDetailLoaded) {
      final currentState = state as FoodDetailLoaded;
      emit(
        currentState.copyWith(
          quantity: event.quantity,
          selectedSize: event.selectedSize,
        ),
      );
    }
  }

  Future<void> _onAddToCart(
    AddToCart event,
    Emitter<FoodDetailState> emit,
  ) async {
    if (state is FoodDetailLoaded) {
      final currentState = state as FoodDetailLoaded;
      try {
        final cartItem = CartItem(
          id: currentState.food.id,
          title: currentState.food.name,
          price: currentState.food.price,
          quantity: currentState.quantity,
          size: currentState.selectedSize,
          imageUrl: currentState.food.imageUrl,
          restaurant: currentState.food.restaurant,
        );

        await repository.addToCart(cartItem);

        // Show success state or navigate back
        emit(currentState.copyWith(isAddedToCart: true));
      } catch (e) {
        emit(
          FoodDetailError(
            message: e.toString(),
            foodId: event.foodId,
          ),
        );
      }
    }
  }
}
