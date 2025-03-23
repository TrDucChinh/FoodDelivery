
import '../../../models/food.dart';
import '../../../models/cart_item_model.dart';
import '../../../features/cart/page/bloc/cart_bloc.dart';
import '../../../features/cart/page/bloc/cart_event.dart';

class FoodDetailRepository {
  final CartBloc cartBloc;

  FoodDetailRepository({required this.cartBloc});

  Future<Food> getFoodDetail(String foodId) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Return mock data
    return Food(
      id: foodId,
      name: 'Pizza Calzone European',
      description: 'A delicious pizza with a blend of European flavors.',
      price: 32.0,
      rating: 4.5,
      restaurant: 'Pizza House',
      imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
      ingredients: ['Cheese', 'Tomato', 'Basil', 'Olive Oil', 'Mushrooms'],
    );
  }

  Future<void> addToCart(CartItem item) async {
    // Add item to cart through CartBloc
    cartBloc.add(CartItemAdded(item));
  }
} 