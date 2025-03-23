import '../../../models/food.dart';
import '../../../models/restaurant.dart';


class FoodRepository {
  Future<List<Food>> getPopularFoods() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return [
      Food(
        id: '1',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/e46d3a2dcea7602f1944fd92a6f5ba9c7fbf1a95f023b1dd6427d913382868bf?placeholderIfAbsent=true',
        name: 'Classic Food',
        price: 9.99,
        rating: 4.7,
        restaurant: 'Food House',
        description: 'A delicious classic food item with perfect seasoning and fresh ingredients.',
        category: 'Main Course',
        ingredients: ['Ingredient 1', 'Ingredient 2', 'Ingredient 3'],
        nutritionInfo: {
          'calories': '500',
          'protein': '25g',
          'carbs': '45g',
          'fat': '20g',
        },
      ),
      Food(
        id: '2',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/a2ecca8d35294091211c7abea50eb6380578d989885c65ad66278e6bd8cfee27?placeholderIfAbsent=true',
        name: 'Cheese Food',
        price: 10.99,
        rating: 4.5,
        restaurant: 'Food House',
        description: 'Creamy and rich cheese-based food item with premium ingredients.',
        category: 'Appetizer',
        ingredients: ['Cheese', 'Herbs', 'Spices'],
        nutritionInfo: {
          'calories': '450',
          'protein': '20g',
          'carbs': '35g',
          'fat': '25g',
        },
      ),
      Food(
        id: '3',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/a2ecca8d35294091211c7abea50eb6380578d989885c65ad66278e6bd8cfee27?placeholderIfAbsent=true',
        name: 'Spicy Food',
        price: 11.99,
        rating: 4.6,
        restaurant: 'Food House',
        description: 'Spicy and flavorful food item with a perfect blend of spices.',
        category: 'Main Course',
        ingredients: ['Spices', 'Herbs', 'Special Sauce'],
        nutritionInfo: {
          'calories': '550',
          'protein': '30g',
          'carbs': '50g',
          'fat': '22g',
        },
      ),
      Food(
        id: '4',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/a2ecca8d35294091211c7abea50eb6380578d989885c65ad66278e6bd8cfee27?placeholderIfAbsent=true',
        name: 'Healthy Food',
        price: 12.99,
        rating: 4.8,
        restaurant: 'Food House',
        description: 'Healthy and nutritious food item made with fresh ingredients.',
        category: 'Healthy',
        ingredients: ['Fresh Vegetables', 'Lean Protein', 'Whole Grains'],
        nutritionInfo: {
          'calories': '400',
          'protein': '28g',
          'carbs': '40g',
          'fat': '15g',
        },
      ),
      Food(
        id: '5',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/a2ecca8d35294091211c7abea50eb6380578d989885c65ad66278e6bd8cfee27?placeholderIfAbsent=true',
        name: 'Dessert Food',
        price: 8.99,
        rating: 4.4,
        restaurant: 'Food House',
        description: 'Sweet and delicious dessert item perfect for any occasion.',
        category: 'Dessert',
        ingredients: ['Sugar', 'Cream', 'Fruits'],
        nutritionInfo: {
          'calories': '350',
          'protein': '5g',
          'carbs': '60g',
          'fat': '12g',
        },
      ),
    ];
  }

  Future<List<Restaurant>> getOpenRestaurants() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return [
      Restaurant(
        id: '1',
        name: 'Food House',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/1a71464485998028c1fd034ea7964f99a54c8a9e0279d4cbaba1bf887e02cae3?placeholderIfAbsent=true',
        rating: 4.7,
        deliveryTime: '20 min',
        deliveryFee: 'Free',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
      ),
      Restaurant(
        id: '2',
        name: 'Food House',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/1a71464485998028c1fd034ea7964f99a54c8a9e0279d4cbaba1bf887e02cae3?placeholderIfAbsent=true',
        rating: 4.7,
        deliveryTime: '20 min',
        deliveryFee: 'Free',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
      ),
      Restaurant(
        id: '3',
        name: 'Food House',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/1a71464485998028c1fd034ea7964f99a54c8a9e0279d4cbaba1bf887e02cae3?placeholderIfAbsent=true',
        rating: 4.7,
        deliveryTime: '20 min',
        deliveryFee: 'Free',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
      ),
      Restaurant(
        id: '4',
        name: 'Food House',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/1a71464485998028c1fd034ea7964f99a54c8a9e0279d4cbaba1bf887e02cae3?placeholderIfAbsent=true',
        rating: 4.7,
        deliveryTime: '20 min',
        deliveryFee: 'Free',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
      ),
    ];
  }

  Future<List<Food>> searchFoods(String keyword) async {
    final allFoods = await getPopularFoods();
    return allFoods.where((food) => 
      food.name.toLowerCase().contains(keyword.toLowerCase()),
    ).toList();
  }

  Future<List<Restaurant>> searchRestaurants(String keyword) async {
    final allRestaurants = await getOpenRestaurants();
    return allRestaurants.where((restaurant) => 
      restaurant.name.toLowerCase().contains(keyword.toLowerCase()),
    ).toList();
  }
}
