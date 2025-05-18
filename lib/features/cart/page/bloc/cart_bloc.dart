import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../models/cart_item_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';


class CartBloc extends Bloc<CartEvent, CartState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  static const String _defaultAddress = '2118 Thornridge Cir. Syracuse';

  CartBloc() : super(CartInitial()) {
    on<CartStarted>(_onStarted);
    on<CartItemAdded>(_onItemAdded);
    on<CartItemRemoved>(_onItemRemoved);
    on<CartItemIncremented>(_onItemIncremented);
    on<CartItemDecremented>(_onItemDecremented);
    on<CartOrderPlaced>(_onOrderPlaced);
    on<SyncCartQuantities>(_onSyncCartQuantities);
  }

  Future<void> _onStarted(CartStarted event, Emitter<CartState> emit) async {
    // emit(CartLoading());
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        emit(CartLoaded(items: [], deliveryAddress: _defaultAddress));
        return;
      }

      // Fetch cart items from Firestore
      final cartSnapshot = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .collection('carts')
          .get();

      final items = cartSnapshot.docs.map((doc) {
        final data = doc.data();
        return CartItem(
          id: data['foodId'] as String,
          title: data['foodName'] as String,
          price: (data['price'] as num).toDouble(),
          quantity: data['quantity'] as int,
          imageUrl: data['imageUrl'] as String,
          size: data['size'] as String,
          restaurant: data['restaurant'] as String,
        );
      }).toList();

      emit(
        CartLoaded(
          items: items,
          deliveryAddress: _defaultAddress,
        ),
      );
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> _onItemAdded(CartItemAdded event, Emitter<CartState> emit) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      final cartRef = _firestore
          .collection('users')
          .doc(currentUser.uid)
          .collection('carts')
          .doc(event.item.id);

      // Check if item exists
      final docSnapshot = await cartRef.get();
      if (docSnapshot.exists) {
        // Update existing item
        final currentData = docSnapshot.data()!;
        final currentQuantity = currentData['quantity'] as int;
        await cartRef.update({
          'quantity': currentQuantity + event.item.quantity,
        });
      } else {
        // Add new item
        await cartRef.set({
          'foodId': event.item.id,
          'foodName': event.item.title,
          'price': event.item.price,
          'quantity': event.item.quantity,
          'imageUrl': event.item.imageUrl,
          'size': event.item.size,
          'restaurant': event.item.restaurant,
          'addedAt': FieldValue.serverTimestamp(),
        });
      }

      // Fetch updated cart
      add(CartStarted());
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> _onItemRemoved(CartItemRemoved event, Emitter<CartState> emit) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .collection('carts')
          .doc(event.itemId)
          .delete();

      // Fetch updated cart
      add(CartStarted());
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> _onItemIncremented(CartItemIncremented event, Emitter<CartState> emit) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      final cartRef = _firestore
          .collection('users')
          .doc(currentUser.uid)
          .collection('carts')
          .doc(event.itemId);

      final docSnapshot = await cartRef.get();
      if (docSnapshot.exists) {
        final currentData = docSnapshot.data()!;
        final currentQuantity = currentData['quantity'] as int;
        await cartRef.update({
          'quantity': currentQuantity + 1,
        });
      }

      // Fetch updated cart
      add(CartStarted());
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> _onItemDecremented(CartItemDecremented event, Emitter<CartState> emit) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      final cartRef = _firestore
          .collection('users')
          .doc(currentUser.uid)
          .collection('carts')
          .doc(event.itemId);

      final docSnapshot = await cartRef.get();
      if (docSnapshot.exists) {
        final currentData = docSnapshot.data()!;
        final currentQuantity = currentData['quantity'] as int;
        
        if (currentQuantity > 1) {
          await cartRef.update({
            'quantity': currentQuantity - 1,
          });
        } else {
          await cartRef.delete();
        }
      }

      // Fetch updated cart
      add(CartStarted());
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> _onOrderPlaced(CartOrderPlaced event, Emitter<CartState> emit) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      if (state is CartLoaded) {
        final currentState = state as CartLoaded;
        
        // Create order from cart items
        // final order = Order.fromCartItems(currentState.items);
        
        // Clear the cart in Firestore
        final cartSnapshot = await _firestore
            .collection('users')
            .doc(currentUser.uid)
            .collection('carts')
            .get();

        final batch = _firestore.batch();
        for (var doc in cartSnapshot.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();

        // Emit empty cart state
        emit(
          CartLoaded(
            items: [],
            deliveryAddress: currentState.deliveryAddress,
          ),
        );

        // Add order to OrderBloc
        // event.orderBloc.add(OrderAdded(order));
      }
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> _onSyncCartQuantities(SyncCartQuantities event, Emitter<CartState> emit) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      final batch = _firestore.batch();
      
      for (var entry in event.quantities.entries) {
        final cartRef = _firestore
            .collection('users')
            .doc(currentUser.uid)
            .collection('carts')
            .doc(entry.key);
            
        batch.update(cartRef, {'quantity': entry.value});
      }

      await batch.commit();
      
      // Fetch updated cart
      add(CartStarted());
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }
}
