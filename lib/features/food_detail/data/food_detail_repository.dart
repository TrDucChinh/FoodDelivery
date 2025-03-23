import 'package:food_delivery_app/models/food.dart';

class FoodDetailRepository {
  Future<Food> getFoodDetail(String id) async {
    // TODO: Implement actual API call
    // This is mock data for now
    await Future.delayed(const Duration(seconds: 1));
    return Food(
      id: id,
      name: 'Delicious Food',
      description: 'A mouth-watering dish that will satisfy your cravings',
      price: 15.99,
      imageUrl: 'https://example.com/food.jpg',
      rating: 4.5,
      restaurant: 'Restaurant Name',
      category: 'Main Course',
      ingredients: ['Ingredient 1', 'Ingredient 2', 'Ingredient 3'],
      nutritionInfo: {
        'calories': '500',
        'protein': '25g',
        'carbs': '45g',
        'fat': '20g',
      },
    );
  }
} 