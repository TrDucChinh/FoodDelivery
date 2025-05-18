class Food {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String restaurant;
  final String imageUrl;
  final String? category;
  final String? deliveryFee;
  final String? deliveryTime;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.restaurant,
    required this.imageUrl,
    this.category,
    this.deliveryFee,
    this.deliveryTime,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      category: json['category'] as String?,
      restaurant: json['restaurant'] as String,
      deliveryFee: json['deliveryFee'] as String?,
      deliveryTime: json['deliveryTime'] as String?,
    );
  }
}