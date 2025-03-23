

class CartItem {
  final String id;
  final String title;
  final double price;
  final int quantity;
  final String size;
  final String imageUrl;

  CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
    required this.size,
    required this.imageUrl,
  });

  double get total => price * quantity;

  CartItem copyWith({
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
    );
  }
}