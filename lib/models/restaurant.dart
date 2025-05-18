class Restaurant {
  final String id;
  final String name;
  final String imageUrl;
  final List<String> categories;
  final double rating;
  final String deliveryFee;
  final String deliveryTime;
  final String description;

  Restaurant({

    required this.id,
    required this.name,
    required this.imageUrl,
    required this.categories,
    required this.rating,
    required this.deliveryFee,
    required this.deliveryTime,
    required this.description,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      categories: json['categories'] as List<String>,
      rating: json['rating'] as double,
      deliveryFee: json['deliveryFee'] as String,
      deliveryTime: json['deliveryTime'] as String,
      description: json['description'] as String,
    );
  }
}