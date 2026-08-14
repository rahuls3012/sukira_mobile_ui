import 'package:flutter/material.dart';

/// Represents a single sellable product shown across the Home Screen
/// (Featured, Best Sellers, New Arrivals, Trending, Recommended, etc).
///
/// This model is intentionally plain-Dart (no backend coupling) so it can be
/// swapped for your real API/DTO model with minimal changes — just make sure
/// your API response maps into these fields, or add a `fromJson` factory.
class BeautyProduct {
  final String id;
  final String name;
  final String brand;
  final String imageUrl;
  final double price;
  final double? originalPrice; // null / equal to price => no discount
  final double? rating; // 0.0 - 5.0, null => no ratings yet
  final int reviewCount;
  final bool inStock;
  final bool isNew;
  final bool isTrending;
  final List<Color> shades; // e.g. lipstick / foundation shade swatches
  bool isWishlisted;

  BeautyProduct({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.price,
    this.originalPrice,
    this.rating,
    this.reviewCount = 0,
    this.inStock = true,
    this.isNew = false,
    this.isTrending = false,
    this.shades = const [],
    this.isWishlisted = false,
  });

  bool get hasDiscount => originalPrice != null && originalPrice! > price;

  int get discountPercent {
    if (!hasDiscount) return 0;
    return (((originalPrice! - price) / originalPrice!) * 100).round();
  }
}

class BeautyCategory {
  final String id;
  final String title;
  final String imageAsset;
  final Color tint;

  const BeautyCategory({
    required this.id,
    required this.title,
    required this.imageAsset,
    required this.tint,
  });
}

class PromoBanner {
  final String id;
  final String imageAsset;
  final String title;
  final String subtitle;
  final String ctaText;

  const PromoBanner({
    required this.id,
    required this.imageAsset,
    required this.title,
    required this.subtitle,
    this.ctaText = 'Shop Now',
  });
}

class BeautyBrand {
  final String id;
  final String name;
  final String logoAsset;

  const BeautyBrand({
    required this.id,
    required this.name,
    required this.logoAsset,
  });
}
