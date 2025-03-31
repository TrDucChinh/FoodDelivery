import 'cart_item_model.dart';

class Order {
  final String id;
  final String restaurantName;
  final String orderNumber;
  final double price;
  final String date;
  final String itemCount;
  final List<CartItem> items;

  Order({
    required this.id,
    required this.restaurantName,
    required this.orderNumber,
    required this.price,
    required this.date,
    required this.itemCount,
    required this.items,
  });

  factory Order.fromCartItems(List<CartItem> items) {
    final now = DateTime.now();
    final date = '${now.day} ${_getMonthName(now.month)}, ${now.hour}:${now.minute.toString().padLeft(2, '0')}';
    
    return Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      restaurantName: items.first.restaurant,
      orderNumber: DateTime.now().millisecondsSinceEpoch.toString().substring(0, 6),
      price: items.fold(0, (sum, item) => sum + (item.price * item.quantity)),
      date: date,
      itemCount: items.length.toString().padLeft(2, '0'),
      items: items,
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
      'date': date,
      'itemCount': itemCount,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      restaurantName: json['restaurantName'] as String,
      orderNumber: json['orderNumber'] as String,
      price: (json['price'] as num).toDouble(),
      date: json['date'] as String,
      itemCount: json['itemCount'] as String,
      items: (json['items'] as List)
          .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
} 