class CartItem {
  final String id;
  final String title;
  final double price;
  final int quantity;
  final String size;
  final String imageUrl;
  final String restaurant;
  

  CartItem({
    required this.restaurant,
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
    required this.size,
    required this.imageUrl,
    
  });

  double get total => price * quantity;

  CartItem copyWith({
    String? restaurant,
    String? id,
    String? title,
    double? price,
    int? quantity,
    String? size,
    String? imageUrl,
  }) {
    return CartItem(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      size: size ?? this.size,
      imageUrl: imageUrl ?? this.imageUrl,
      restaurant: restaurant ?? this.restaurant,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'quantity': quantity,
      'size': size,
      'imageUrl': imageUrl,
      'restaurant': restaurant,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'] as int,
      size: json['size'] as String,
      imageUrl: json['imageUrl'] as String,
      restaurant: json['restaurant'] as String,
    );
  }
}