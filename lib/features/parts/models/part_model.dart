class Part {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String brand;
  final List<String> compatibleWith;
  final String imageUrl;
  final bool inStock;
  final double rating;
  final int? stockCount;
  final String? sku;
  final List<String>? images;
  final Map<String, String>? specifications;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Part({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.brand,
    required this.compatibleWith,
    required this.imageUrl,
    required this.inStock,
    required this.rating,
    this.stockCount,
    this.sku,
    this.images,
    this.specifications,
    this.createdAt,
    this.updatedAt,
  });

  // Convert Part to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'brand': brand,
      'compatibleWith': compatibleWith,
      'imageUrl': imageUrl,
      'inStock': inStock,
      'rating': rating,
      'stockCount': stockCount,
      'sku': sku,
      'images': images,
      'specifications': specifications,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  // Create Part from JSON
  factory Part.fromJson(Map<String, dynamic> json) {
    return Part(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      brand: json['brand'] as String,
      compatibleWith: List<String>.from(json['compatibleWith'] as List),
      imageUrl: json['imageUrl'] as String,
      inStock: json['inStock'] as bool,
      rating: (json['rating'] as num).toDouble(),
      stockCount: json['stockCount'] as int?,
      sku: json['sku'] as String?,
      images: json['images'] != null ? List<String>.from(json['images'] as List) : null,
      specifications: json['specifications'] != null ? Map<String, String>.from(json['specifications'] as Map) : null,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt'] as String) : null,
    );
  }

  // Create a copy of the Part with some fields updated
  Part copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? brand,
    List<String>? compatibleWith,
    String? imageUrl,
    bool? inStock,
    double? rating,
    int? stockCount,
    String? sku,
    List<String>? images,
    Map<String, String>? specifications,
  }) {
    return Part(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      brand: brand ?? this.brand,
      compatibleWith: compatibleWith ?? this.compatibleWith,
      imageUrl: imageUrl ?? this.imageUrl,
      inStock: inStock ?? this.inStock,
      rating: rating ?? this.rating,
      stockCount: stockCount ?? this.stockCount,
      sku: sku ?? this.sku,
      images: images ?? this.images,
      specifications: specifications ?? this.specifications,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
