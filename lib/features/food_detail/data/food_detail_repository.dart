import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../models/food.dart';
import '../../../models/cart_item_model.dart';
import '../../../features/cart/page/bloc/cart_bloc.dart';
import '../../../features/cart/page/bloc/cart_event.dart';

class FoodDetailRepository {
  final CartBloc cartBloc;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  FoodDetailRepository({required this.cartBloc});

  Future<Food> getFoodDetail(String foodId) async {
    try {
      final DocumentSnapshot foodDoc = await _firestore
          .collection('foods')
          .doc(foodId)
          .get();

      if (!foodDoc.exists) {
        throw Exception('Food not found');
      }

      final data = foodDoc.data() as Map<String, dynamic>;
      final String restaurantName = data['restaurant'] as String;

      // Get restaurant details
      final QuerySnapshot restaurantSnapshot = await _firestore
          .collection('restaurants')
          .where('name', isEqualTo: restaurantName)
          .limit(1)
          .get();

      String? deliveryFee;
      String? deliveryTime;

      if (restaurantSnapshot.docs.isNotEmpty) {
        final restaurantData = restaurantSnapshot.docs.first.data() as Map<String, dynamic>;
        deliveryFee = restaurantData['deliveryFee'] as String;
        deliveryTime = restaurantData['deliveryTime'] as String;
      }

      return Food(
        id: foodDoc.id,
        name: data['name'] as String,
        description: data['description'] as String,
        price: (data['price'] as num).toDouble(),
        rating: (data['rating'] as num).toDouble(),
        restaurant: restaurantName,
        imageUrl: data['imageUrl'] as String,
        category: data['category'] as String?,
        deliveryFee: deliveryFee,
        deliveryTime: deliveryTime,
      );
    } catch (e) {
      print('Error fetching food detail: $e');
      rethrow;
    }
  }

  Future<void> addToCart(CartItem item) async {
    // Add item to cart through CartBloc
    cartBloc.add(CartItemAdded(item));
  }
} 