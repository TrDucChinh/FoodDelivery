import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../../models/cart_item_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../../../core/api.dart';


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
    on<UpdateDeliveryAddress>((event, emit) {
      if (state is CartLoaded) {
        final currentState = state as CartLoaded;
        emit(CartLoaded(
          items: currentState.items,
          deliveryAddress: event.address,
        ),);
      }
    });
  }

  Future<String> _getCurrentAddress() async {
    try {
      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return _defaultAddress;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return _defaultAddress;
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Get address from coordinates using Goong API
      final url = 'https://rsapi.goong.io/Geocode?latlng=${position.latitude},${position.longitude}&api_key=$goongApiKey';
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['results'] != null && data['results'].isNotEmpty) {
          return data['results'][0]['formatted_address'] ?? _defaultAddress;
        }
      }
      return _defaultAddress;
    } catch (e) {
      return _defaultAddress;
    }
  }

  Future<void> _onStarted(CartStarted event, Emitter<CartState> emit) async {
    emit(CartLoading());
    try {
      final currentUser = _auth.currentUser;
      final currentAddress = await _getCurrentAddress();

      if (currentUser == null) {
        emit(CartLoaded(items: [], deliveryAddress: currentAddress));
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

      emit(CartLoaded(items: items, deliveryAddress: currentAddress));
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

      // Update state immediately
      if (state is CartLoaded) {
        final currentState = state as CartLoaded;
        final updatedItems = List<CartItem>.from(currentState.items);
        final existingItemIndex = updatedItems.indexWhere((item) => item.id == event.item.id);
        
        if (existingItemIndex != -1) {
          final existingItem = updatedItems[existingItemIndex];
          updatedItems[existingItemIndex] = existingItem.copyWith(
            quantity: existingItem.quantity + event.item.quantity,
          );
        } else {
          updatedItems.add(event.item);
        }
        
        emit(CartLoaded(
          items: updatedItems,
          deliveryAddress: currentState.deliveryAddress,
        ),);
      } else {
        add(CartStarted());
      }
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

      // Update state immediately
      if (state is CartLoaded) {
        final currentState = state as CartLoaded;
        final updatedItems = currentState.items.where((item) => item.id != event.itemId).toList();
        emit(CartLoaded(
          items: updatedItems,
          deliveryAddress: currentState.deliveryAddress,
        ),);
      } else {
        add(CartStarted());
      }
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

        // Update state immediately
        if (state is CartLoaded) {
          final currentState = state as CartLoaded;
          final updatedItems = currentState.items.map((item) {
            if (item.id == event.itemId) {
              return item.copyWith(quantity: item.quantity + 1);
            }
            return item;
          }).toList();
          
          emit(CartLoaded(
            items: updatedItems,
            deliveryAddress: currentState.deliveryAddress,
          ),);
        }
      }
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

          // Update state immediately
          if (state is CartLoaded) {
            final currentState = state as CartLoaded;
            final updatedItems = currentState.items.map((item) {
              if (item.id == event.itemId) {
                return item.copyWith(quantity: item.quantity - 1);
              }
              return item;
            }).toList();
            
            emit(CartLoaded(
              items: updatedItems,
              deliveryAddress: currentState.deliveryAddress,
            ),);
          }
        } else {
          await cartRef.delete();
          add(CartItemRemoved(event.itemId));
        }
      }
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
        
        final cartSnapshot = await _firestore
            .collection('users')
            .doc(currentUser.uid)
            .collection('carts')
            .get();

        final batch = _firestore.batch();
        for (final doc in cartSnapshot.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();

        // Emit empty cart state immediately
        emit(CartLoaded(
          items: [],
          deliveryAddress: currentState.deliveryAddress,
        ),);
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
      
      for (final entry in event.quantities.entries) {
        final cartRef = _firestore
            .collection('users')
            .doc(currentUser.uid)
            .collection('carts')
            .doc(entry.key);
            
        batch.update(cartRef, {'quantity': entry.value});
      }

      await batch.commit();
      
      // Update state immediately
      if (state is CartLoaded) {
        final currentState = state as CartLoaded;
        final updatedItems = currentState.items.map((item) {
          final newQuantity = event.quantities[item.id];
          if (newQuantity != null) {
            return item.copyWith(quantity: newQuantity);
          }
          return item;
        }).toList();
        
        emit(CartLoaded(
          items: updatedItems,
          deliveryAddress: currentState.deliveryAddress,
        ),);
      } else {
        add(CartStarted());
      }
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }
}
