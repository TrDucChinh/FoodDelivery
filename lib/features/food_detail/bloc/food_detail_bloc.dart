import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/food_detail_repository.dart';
import 'food_detail_event.dart';
import 'food_detail_state.dart';

class FoodDetailBloc extends Bloc<FoodDetailEvent, FoodDetailState> {
  final FoodDetailRepository repository;

  FoodDetailBloc({required this.repository}) : super(FoodDetailInitial()) {
    on<LoadFoodDetail>(_onLoadFoodDetail);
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
      emit(FoodDetailLoaded(food: food));
    } catch (e) {
      emit(
        FoodDetailError(
          message: e.toString(),
          foodId: event.foodId,
        ),
      );
    }
  }

  void _onUpdateQuantity(
    UpdateQuantity event,
    Emitter<FoodDetailState> emit,
  ) {
    if (state is FoodDetailLoaded) {
      final currentState = state as FoodDetailLoaded;
      emit(currentState.copyWith(quantity: event.quantity));
    }
  }

  Future<void> _onAddToCart(
    AddToCart event,
    Emitter<FoodDetailState> emit,
  ) async {
    if (state is FoodDetailLoaded) {
      final currentState = state as FoodDetailLoaded;
      try {
        // TODO: Implement add to cart functionality
        // await repository.addToCart(event.foodId, currentState.quantity);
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
