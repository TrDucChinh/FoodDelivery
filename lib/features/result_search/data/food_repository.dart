import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../models/food.dart';
import '../../../models/restaurant.dart';

class FoodRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Food>> getPopularFoods() async {
    try {
      final QuerySnapshot foodSnapshot = await _firestore.collection('foods').get();
      
      return foodSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Food(
          id: doc.id,
          name: data['name'] as String,
          description: data['description'] as String,
          price: (data['price'] as num).toDouble(),
          rating: (data['rating'] as num).toDouble(),
          restaurant: data['restaurant'] as String,
          imageUrl: data['imageUrl'] as String,
          ingredients: List<String>.from(data['ingredients'] as List),
          category: data['category'] as String?,
          nutritionInfo: Map<String, String>.from(data['nutritionInfo'] as Map),
        );
      }).toList();
    } catch (e) {
      print('Error fetching foods: $e');
      rethrow;
    }
  }

  Future<List<Food>> getFoodsByCategory(String category) async {
    try {
      final QuerySnapshot foodSnapshot = await _firestore
          .collection('foods')
          .where('category', isEqualTo: category)
          .get();
      
      return foodSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Food(
          id: doc.id,
          name: data['name'] as String,
          description: data['description'] as String,
          price: (data['price'] as num).toDouble(),
          rating: (data['rating'] as num).toDouble(),
          restaurant: data['restaurant'] as String,
          imageUrl: data['imageUrl'] as String,
          ingredients: List<String>.from(data['ingredients'] as List),
          category: data['category'] as String?,
          nutritionInfo: Map<String, String>.from(data['nutritionInfo'] as Map),
        );
      }).toList();
    } catch (e) {
      print('Error fetching foods by category: $e');
      rethrow;
    }
  }

  Future<List<Restaurant>> getOpenRestaurants() async {
    try {
     final QuerySnapshot restaurantSnapshot = await _firestore.collection('restaurants').get();
      
      return restaurantSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Restaurant(
          id: doc.id,
          name: data['name'] as String,
          imageUrl: data['imageUrl'] as String,
          categories: List<String>.from(data['categories'] as List),
          rating: (data['rating'] as num).toDouble(),
          deliveryFee: data['deliveryFee'] as String,
          deliveryTime: data['deliveryTime'] as String,
        );
      }).toList();
    } catch (e) {
      print('Error fetching restaurants: $e');
      rethrow;
    }
  }

  Future<List<Restaurant>> getOpenRestaurantsByCategory(String category) async {
    try {
      final QuerySnapshot restaurantSnapshot = await _firestore
          .collection('restaurants')
          .where('categories', arrayContains: category)
          .get();
      
      return restaurantSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Restaurant(
          id: doc.id,
          name: data['name'] as String,
          imageUrl: data['imageUrl'] as String,
          categories: List<String>.from(data['categories'] as List),
          rating: (data['rating'] as num).toDouble(),
          deliveryFee: data['deliveryFee'] as String,
          deliveryTime: data['deliveryTime'] as String,
        );
      }).toList();
    } catch (e) {
      print('Error fetching restaurants by category: $e');
      rethrow;
    }
  }

  Future<List<Food>> searchFoods(String keyword) async {
    try {
      final QuerySnapshot foodSnapshot = await _firestore
          .collection('foods')
          .where('name', isGreaterThanOrEqualTo: keyword)
          .where('name', isLessThanOrEqualTo: keyword + '\uf8ff')
          .get();
      
      return foodSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Food(
          id: doc.id,
          name: data['name'] as String,
          description: data['description'] as String,
          price: (data['price'] as num).toDouble(),
          rating: (data['rating'] as num).toDouble(),
          restaurant: data['restaurant'] as String,
          imageUrl: data['imageUrl'] as String,
          ingredients: List<String>.from(data['ingredients'] as List),
          category: data['category'] as String?,
          nutritionInfo: Map<String, String>.from(data['nutritionInfo'] as Map),
        );
      }).toList();
    } catch (e) {
      print('Error searching foods: $e');
      rethrow;
    }
  }

  Future<List<Restaurant>> searchRestaurants(String keyword) async {
    try {
      final QuerySnapshot restaurantSnapshot = await _firestore
          .collection('restaurants')
          .where('name', isGreaterThanOrEqualTo: keyword)
          .where('name', isLessThanOrEqualTo: keyword + '\uf8ff')
          .get();
      
      return restaurantSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Restaurant(
          id: doc.id,
          name: data['name'] as String,
          imageUrl: data['imageUrl'] as String,
          categories: List<String>.from(data['categories'] as List),
          rating: (data['rating'] as num).toDouble(),
          deliveryFee: data['deliveryFee'] as String,
          deliveryTime: data['deliveryTime'] as String,
        );
      }).toList();
    } catch (e) {
      print('Error searching restaurants: $e');
      rethrow;
    }
  }
}
