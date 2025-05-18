import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../models/category.dart';
import '../../../models/restaurant.dart';

class RestaurantRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Category>> getCategories() async {
    try {
      final QuerySnapshot categorySnapshot = await _firestore.collection('categories').get();
      
      return categorySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Category(
          id: doc.id,
          name: data['name'] as String,
          imageUrl: data['imageUrl'] as String,
        );
      }).toList();
    } catch (e) {
      print('Error fetching categories: $e');
      rethrow;
    }
  }

  Future<List<Restaurant>> getRestaurants() async {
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
          description: data['description'] as String,
        );
      }).toList();
    } catch (e) {
      print('Error fetching restaurants: $e');
      rethrow;
    }
  }
}