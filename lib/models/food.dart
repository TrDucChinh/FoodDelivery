class Food {
  final String id;
  final String imageUrl;
  final String name;
  final double price;
  final double rating;
  final String restaurant;

  Food({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.rating,
    required this.restaurant,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      restaurant: json['restaurant'] as String,
    );
  }
}