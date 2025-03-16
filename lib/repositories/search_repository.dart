import '../models/restaurant.dart';
import '../screens/search/bloc/search_state.dart';

class SearchRepository {
  Future<List<Restaurant>> getSuggestedRestaurants() async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));
    return [
        Restaurant(
        id: '1',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: 'Burger - Chiken - Riche - Wings',
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
      Restaurant(
        id: '2',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: 'Burger - Chiken - Riche - Wings',
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
      Restaurant(
        id: '3',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: 'Burger - Chiken - Riche - Wings',
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
    ];
  }

  Future<List<FoodItem>> getPopularFoodItems() async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const FoodItem(
        title: 'European Pizza',
        restaurant: 'Uttora Coffe House',
        imageUrl: '',
      ),
      const FoodItem(
        title: 'Buffalo Pizza',
        restaurant: 'Cafenio Coffee Club',
        imageUrl: '',
      ),
    ];
  }

  Future<List<String>> getRecentKeywords() async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 300));
    return ['Burger', 'Sandwich', 'Pizza', 'Sanwich'];
  }
}