import 'package:food_delivery_app/models/food.dart';

import '../../../models/restaurant.dart';

class SearchRepository {
  Future<List<Restaurant>> getSuggestedRestaurants() async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      Restaurant(
        id: '1',
        name: 'rose garden restaurant',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
      Restaurant(
        id: '2',
        name: 'rose garden restaurant',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
      Restaurant(
        id: '3',
        name: 'rose garden restaurant',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
      Restaurant(
        id: '1',
        name: 'rose garden restaurant',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
    ];
  }

  Future<List<Food>> getPopularFoodItems() async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      Food(
        id: '1',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        name: 'Buffalo Pizza',
        price: 12.99,
        rating: 4.5,
        restaurant: 'rose garden restaurant',
      ),
      Food(
        id: '2',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        name: 'Buffalo Pizza',
        price: 12.99,
        rating: 4.5,
        restaurant: 'rose garden restaurant',
      ),
      Food(
        id: '3',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        name: 'Buffalo Pizza',
        price: 12.99,
        rating: 4.5,
        restaurant: 'rose garden restaurant',
      ),
    ];
  }

  Future<List<String>> getRecentKeywords() async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 300));
    return ['Burger', 'Sandwich', 'Pizza', 'Sanwich'];
  }
}
