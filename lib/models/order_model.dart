import 'package:equatable/equatable.dart';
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
    final date = '${now.day} ${_getMonthName(now.month)}, ${now.hour}:${now.minute.toString().padLeft(2, '0')}';
    
    return Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      restaurantName: items.first.restaurant,
      orderNumber: DateTime.now().millisecondsSinceEpoch.toString().substring(0, 6),
      price: items.fold(0, (sum, item) => sum + (item.price * item.quantity)),
      date: DateTime.parse(date),
      itemCount: items.length,
      status: 'Pending',
      items: items.map((item) => item.toJson()).toList(),
    );
  }

  static String _getMonthName(int month) {
    const months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'];
    return months[month - 1];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'restaurantName': restaurantName,
      'orderNumber': orderNumber,
      'price': price,
      'date': date.toIso8601String(),
      'itemCount': itemCount.toString().padLeft(2, '0'),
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
      date: DateTime.parse(json['date'] as String),
      itemCount: int.parse(json['itemCount'] as String),
      status: json['status'] as String,
      items: json['items'] as List<Map<String, dynamic>>,
    );
  }
} 