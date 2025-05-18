import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'restaurant_detail_event.dart';
import 'restaurant_detail_state.dart';

class RestaurantDetailBloc
    extends Bloc<RestaurantDetailEvent, RestaurantDetailState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RestaurantDetailBloc() : super(RestaurantDetailLoaded.initial()) {
    on<LoadRestaurantDetailsEvent>(_onLoadRestaurantDetails);
    on<SelectCategoryEvent>(_onSelectCategory);
    on<AddToCartEvent>(_onAddToCart);
  }

  Future<void> _onLoadRestaurantDetails(
    LoadRestaurantDetailsEvent event,
    Emitter<RestaurantDetailState> emit,
  ) async {
    emit(RestaurantDetailLoading());
    try {
      // Fetch restaurant details from Firestore
      final restaurantDoc = await _firestore
          .collection('restaurants')
          .doc(event.restaurantId)
          .get();

      if (!restaurantDoc.exists) {
        throw Exception('Restaurant not found');
      }

      final restaurantData = restaurantDoc.data()!;
      
      // Fetch menu items for this restaurant from foods collection
      final menuItemsSnapshot = await _firestore
          .collection('foods')
          .where('restaurant', isEqualTo: restaurantData['name'])
          .get();

      final menuItems = menuItemsSnapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'id': doc.id,
          'title': data['name'] ?? '',
          'restaurant': restaurantData['name'] ?? '',
          'price': '\$${data['price']?.toString() ?? '0'}',
          'imageUrl': data['imageUrl'] ?? '',
          'rating': (data['rating'] ?? 0.0).toDouble(),
          'description': data['description'] ?? '',
          'category': data['category'] ?? '',
        };
      }).toList();

      emit(
        RestaurantDetailLoaded(
          id: event.restaurantId,
          name: restaurantData['name'] ?? '',
          imageUrl: restaurantData['imageUrl'] ?? '',
          categories: List<String>.from(restaurantData['categories'] ?? []),
          rating: (restaurantData['rating'] ?? 0.0).toDouble(),
          deliveryFee: restaurantData['deliveryFee'] ?? '',
          deliveryTime: restaurantData['deliveryTime'] ?? '',
          description: restaurantData['description'] ?? '',
          selectedCategoryIndex: 0,
          menuItems: menuItems,
        ),
      );
    } catch (e) {
      emit(RestaurantDetailError(e.toString()));
    }
  }

  Future<void> _onSelectCategory(
    SelectCategoryEvent event,
    Emitter<RestaurantDetailState> emit,
  ) async {
    if (state is RestaurantDetailLoaded) {
      final currentState = state as RestaurantDetailLoaded;
      final selectedCategory = currentState.categories[event.categoryIndex];

      try {
        // Fetch menu items for the selected category from foods collection
        final menuItemsSnapshot = await _firestore
            .collection('foods')
            .where('restaurant', isEqualTo: currentState.name)
            .where('category', isEqualTo: selectedCategory)
            .get();

        final menuItems = menuItemsSnapshot.docs.map((doc) {
          final data = doc.data();
          return {
            'id': doc.id,
            'title': data['name'] ?? '',
            'restaurant': currentState.name,
            'price': '\$${data['price']?.toString() ?? '0'}',
            'imageUrl': data['imageUrl'] ?? '',
            'rating': (data['rating'] ?? 0.0).toDouble(),
            'description': data['description'] ?? '',
            'category': data['category'] ?? '',
          };
        }).toList();

        emit(currentState.copyWith(
          selectedCategoryIndex: event.categoryIndex,
          menuItems: menuItems,
        ));
      } catch (e) {
        emit(RestaurantDetailError(e.toString()));
      }
    }
  }

  Future<void> _onAddToCart(
    AddToCartEvent event,
    Emitter<RestaurantDetailState> emit,
  ) async {
    // TODO: Implement add to cart functionality
    // This would typically involve updating a cart state or making an API call
  }
}
