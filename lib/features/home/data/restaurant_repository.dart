import '../../../models/category.dart';
import '../../../models/restaurant.dart';

class RestaurantRepository {
  Future<List<Category>> getCategories() async {
    // Simulate API call
    await Future.delayed(Duration(seconds: 1));
    return [
      Category(
        id: '1',
        name: 'Pizza',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/ad12b7bb8b374843e5ad5921abb5248c7a9f535fc12275e694341271e1bdac5c?placeholderIfAbsent=true',
      ),
      Category(
        id: '2',
        name: 'Burger',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/ad12b7bb8b374843e5ad5921abb5248c7a9f535fc12275e694341271e1bdac5c?placeholderIfAbsent=true',
      ),
      Category(
        id: '3',
        name: 'Burger',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/ad12b7bb8b374843e5ad5921abb5248c7a9f535fc12275e694341271e1bdac5c?placeholderIfAbsent=true',
      ),

      Category(
        id: '4',
        name: 'Burger',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/ad12b7bb8b374843e5ad5921abb5248c7a9f535fc12275e694341271e1bdac5c?placeholderIfAbsent=true',
      ),
      Category(
        id: '5',
        name: 'Burger',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/ad12b7bb8b374843e5ad5921abb5248c7a9f535fc12275e694341271e1bdac5c?placeholderIfAbsent=true',
      ),
      Category(
        id: '6',
        name: 'Burger',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/ad12b7bb8b374843e5ad5921abb5248c7a9f535fc12275e694341271e1bdac5c?placeholderIfAbsent=true',
      ),
      Category(
        id: '7',
        name: 'Burger',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/ad12b7bb8b374843e5ad5921abb5248c7a9f535fc12275e694341271e1bdac5c?placeholderIfAbsent=true',
      ),
      
    ];
  }

  Future<List<Restaurant>> getRestaurants() async {
    // Simulate API call
    await Future.delayed(Duration(seconds: 1));
    return [
      Restaurant(
        id: '1',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),

      Restaurant(
        id: '2',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
      Restaurant(
        id: '3',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
      Restaurant(
        id: '4',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),

      Restaurant(
        id: '5',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
      Restaurant(
        id: '6',
        name: 'rose garden restaurant',
        imageUrl: 'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/8f7950a77828be7840f0bba6272cdea9fff38a6ddd87e88b5e7e803f728e8e88?placeholderIfAbsent=true',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
        rating: 4.7,
        deliveryFee: 'Free',
        deliveryTime: '20 min',
      ),
    ];
  }
}