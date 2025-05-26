import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'cart_item_model.dart';

class Order extends Equatable {
  final String id;
  final String restaurantName;
  final String orderNumber;
  final double price;
  final DateTime date;
  final int itemCount;
  final String status;
  final List<Map<String, dynamic>> items;

  const Order({
    required this.id,
    required this.restaurantName,
    required this.orderNumber,
    required this.price,
    required this.date,
    required this.itemCount,
    required this.status,
    required this.items,
  });

  @override
  List<Object?> get props => [
        id,
        restaurantName,
        orderNumber,
        price,
        date,
        itemCount,
        status,
        items,
      ];

  factory Order.fromCartItems(List<CartItem> items) {
    final now = DateTime.now();
    
    return Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      restaurantName: items.first.restaurant,
      orderNumber: DateTime.now().millisecondsSinceEpoch.toString().substring(0, 6),
      price: items.fold(0, (sum, item) => sum + (item.price * item.quantity)),
      date: now,
      itemCount: items.length,
      status: 'Pending',
      items: items.map((item) => item.toJson()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'restaurantName': restaurantName,
      'orderNumber': orderNumber,
      'price': price,
      'date': Timestamp.fromDate(date),
      'itemCount': itemCount,
      'status': status,
      'items': items,
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      restaurantName: json['restaurantName'] as String,
      orderNumber: json['orderNumber'] as String,
      price: (json['price'] as num).toDouble(),
      date: (json['date'] as Timestamp).toDate(),
      itemCount: json['itemCount'] is String 
          ? int.parse(json['itemCount'] as String)
          : json['itemCount'] as int,
      status: json['status'] as String,
      items: List<Map<String, dynamic>>.from(json['items'] as List),
    );
  }
} 