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
      ),
      Food(
        id: '2',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/a2ecca8d35294091211c7abea50eb6380578d989885c65ad66278e6bd8cfee27?placeholderIfAbsent=true',
        name: 'Cheese Food',
        price: 10.99,
        rating: 4.5,
        restaurant: 'Food House',
      ),

       Food(
        id: '2',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/a2ecca8d35294091211c7abea50eb6380578d989885c65ad66278e6bd8cfee27?placeholderIfAbsent=true',
        name: 'Cheese Food',
        price: 10.99,
        rating: 4.5,
        restaurant: 'Food House',
      ),

       Food(
        id: '2',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/a2ecca8d35294091211c7abea50eb6380578d989885c65ad66278e6bd8cfee27?placeholderIfAbsent=true',
        name: 'Cheese Food',
        price: 10.99,
        rating: 4.5,
        restaurant: 'Food House',
      ),

       Food(
        id: '2',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/a2ecca8d35294091211c7abea50eb6380578d989885c65ad66278e6bd8cfee27?placeholderIfAbsent=true',
        name: 'Cheese Food',
        price: 10.99,
        rating: 4.5,
        restaurant: 'Food House',
      ),
    
      // Add more Foods as needed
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
        id: '1',
        name: 'Food House',
        imageUrl:
            'https://cdn.builder.io/api/v1/image/assets/71093f9007ff4144bc549d768b31ecca/1a71464485998028c1fd034ea7964f99a54c8a9e0279d4cbaba1bf887e02cae3?placeholderIfAbsent=true',
        rating: 4.7,
        deliveryTime: '20 min',
        deliveryFee: 'Free',
        categories: ['Burger', 'Chiken', 'Riche', 'Wings'],
      ),
      // Add more restaurants as needed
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
