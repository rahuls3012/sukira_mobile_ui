import 'package:flutter/material.dart';
import '../models/beauty_models.dart';
import 'beauty_product_card.dart';
import 'section_header.dart';

/// Combines a [SectionHeader] with a horizontally scrolling row of
/// [BeautyProductCard]s. Used for Featured, Best Sellers, New Arrivals,
/// Trending, and Recommended For You — so each section is one call instead
/// of duplicated ListView boilerplate.
class ProductRail extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<BeautyProduct> products;
  final VoidCallback? onSeeAll;
  final ValueChanged<BeautyProduct>? onProductTap;
  final ValueChanged<BeautyProduct>? onWishlistTap;

  const ProductRail({
    super.key,
    required this.title,
    required this.products,
    this.subtitle,
    this.onSeeAll,
    this.onProductTap,
    this.onWishlistTap,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title, subtitle: subtitle, onSeeAll: onSeeAll),
        const SizedBox(height: 14),
        SizedBox(
          // Matches BeautyProductCard's default `height` (302) plus a
          // small buffer so its drop shadow isn't clipped by this
          // viewport's edge. If you pass a custom `height` to
          // BeautyProductCard elsewhere, bump this to match.
          height: 316,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final product = products[index];
              return BeautyProductCard(
                product: product,
                onTap: () => onProductTap?.call(product),
                onWishlistTap: () => onWishlistTap?.call(product),
              );
            },
          ),
        ),
      ],
    );
  }
}