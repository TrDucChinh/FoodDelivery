import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart' as firestore;
import 'order_event.dart';
import 'order_state.dart';
import '../../../../models/order_model.dart';


class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final firestore.FirebaseFirestore _firestore = firestore.FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  OrderBloc() : super(OrderInitial()) {
    on<OrderStarted>(_onStarted);
  }

  Future<void> _onStarted(OrderStarted event, Emitter<OrderState> emit) async {
    try {
      emit(OrderLoading());
      
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        emit(OrderError('User not authenticated'));
        return;
      }

      print('Fetching orders for user: ${currentUser.uid}'); // Debug print

      // Fetch orders from Firestore
      final ordersSnapshot = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .collection('orders')
          .orderBy('date', descending: true)
          .get();

      print('Found ${ordersSnapshot.docs.length} orders'); // Debug print

      final orders = ordersSnapshot.docs.map((doc) {
        final data = doc.data();
        print('Order data: $data'); // Debug print
        
        return Order(
          id: doc.id,
          restaurantName: data['restaurantName'] as String,
          orderNumber: data['orderNumber'] as String,
          price: (data['price'] as num).toDouble(),
          date: (data['date'] as firestore.Timestamp).toDate(),
          itemCount: data['itemCount'] as int,
          status: data['status'] as String,
          items: List<Map<String, dynamic>>.from(data['items'] ?? []),
        );
      }).toList();

      print('Converted ${orders.length} orders'); // Debug print
      emit(OrderLoaded(orders: orders));
    } catch (e) {
      print('Error fetching orders: $e'); // Debug print
      emit(OrderError(e.toString()));
    }
  }
} 