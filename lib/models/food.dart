class Food {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String restaurant;
  final String imageUrl;
  final List<String> ingredients;
  final String? category;
  final Map<String, String>? nutritionInfo;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.restaurant,
    required this.imageUrl,
    required this.ingredients,
    this.category,
    this.nutritionInfo,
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
      ingredients: List<String>.from(json['ingredients'] as List),
      nutritionInfo: Map<String, String>.from(json['nutritionInfo'] as Map),
      restaurant: json['restaurant'] as String,
    );
  }
}