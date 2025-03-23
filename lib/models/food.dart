class Food {
  final String id;
  final String imageUrl;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String category;
  final List<String> ingredients;
  final Map<String, String> nutritionInfo;
  final String restaurant;

  Food({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.ingredients,
    required this.nutritionInfo,
    required this.restaurant,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      category: json['category'] as String,
      ingredients: List<String>.from(json['ingredients'] as List),
      nutritionInfo: Map<String, String>.from(json['nutritionInfo'] as Map),
      restaurant: json['restaurant'] as String,
    );
  }
}