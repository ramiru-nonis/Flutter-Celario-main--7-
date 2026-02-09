class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String image;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    required this.quantity,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    // Map category_id or use category name from API if available
    // Assuming API might return 'category' object or just 'category_id'
    // For simplicity, we'll genericize the category if only ID is present
    String categoryName = 'General';
    if (json['category'] != null && json['category'] is Map) {
      categoryName = json['category']['name'] ?? 'General';
    } else if (json['category_name'] != null) {
      categoryName = json['category_name'];
    }

    // Handle image
    // If API returns a full URL, use it. If null, use a placeholder.
    String imageUrl = 'assets/smartphone_pictures/smartphone.jpeg'; // Default
    if (json['image'] != null && json['image'].toString().isNotEmpty) {
      imageUrl = json['image'];
    } else if (json['images'] != null && (json['images'] as List).isNotEmpty) {
       // If images is a list of objects or strings
       var firstImg = (json['images'] as List).first;
       if (firstImg is String) {
         imageUrl = firstImg;
       } else if (firstImg is Map && firstImg['url'] != null) {
         imageUrl = firstImg['url'];
       }
    }

    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown Product',
      description: json['description'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      category: categoryName,
      image: imageUrl,
      quantity: 1, // Default quantity for UI logic
    );
  }
}
