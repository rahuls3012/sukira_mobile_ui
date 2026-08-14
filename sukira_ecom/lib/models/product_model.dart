/// Typed model for a product, matching the fields already present in
/// lib/constants/products.dart. This does NOT change products.dart itself
/// (screens still read the raw List<Map> in Priority 1) — it gives the new
/// CartProvider/WishlistProvider type safety, and screens can migrate to
/// using Product objects instead of Maps as they're redesigned in Priority 2.
class Product {
  final int id;
  final String name;
  final String brand;
  final String category;
  final String subCategory;
  final num price;
  final num discountPrice;
  final double rating;
  final int reviewCount;
  final int stock;
  final String size;
  final String description;
  final List<String> benefits;
  final List<String> ingredients;
  final String image;
  final bool isBestSeller;
  final bool isFeatured;
  final bool isWishlist;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.subCategory,
    required this.price,
    required this.discountPrice,
    required this.rating,
    required this.reviewCount,
    required this.stock,
    required this.size,
    required this.description,
    required this.benefits,
    required this.ingredients,
    required this.image,
    required this.isBestSeller,
    required this.isFeatured,
    required this.isWishlist,
  });

  /// Builds a Product from the raw Map shape used in products.dart.
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int,
      name: map['name']?.toString() ?? '',
      brand: map['brand']?.toString() ?? '',
      category: map['category']?.toString() ?? '',
      subCategory: map['subCategory']?.toString() ?? '',
      price: map['price'] as num? ?? 0,
      discountPrice: map['discountPrice'] as num? ?? map['price'] as num? ?? 0,
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: map['reviewCount'] as int? ?? 0,
      stock: map['stock'] as int? ?? 0,
      size: map['size']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      benefits: (map['benefits'] as List?)?.map((e) => e.toString()).toList() ?? const [],
      ingredients: (map['ingredients'] as List?)?.map((e) => e.toString()).toList() ?? const [],
      image: map['images']?.toString() ?? '',
      isBestSeller: map['isBestSeller'] as bool? ?? false,
      isFeatured: map['isFeatured'] as bool? ?? false,
      isWishlist: map['isWishlist'] as bool? ?? false,
    );
  }

  /// Discount percentage, rounded, or 0 if there's no discount.
  int get discountPercent {
    if (price <= 0 || discountPrice >= price) return 0;
    return (((price - discountPrice) / price) * 100).round();
  }

  bool get hasDiscount => discountPercent > 0;

  bool get inStock => stock > 0;
}
