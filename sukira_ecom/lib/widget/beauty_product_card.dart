import 'package:flutter/material.dart';
import '../constants/beauty_palette.dart';
import '../models/beauty_models.dart';

/// A single, reusable product card used by every product rail on the Home
/// Screen (Featured, Best Sellers, New Arrivals, Trending, Recommended...).
///
/// Handles the edge cases called out in the brief:
/// - long product names -> maxLines + ellipsis
/// - missing image -> graceful fallback icon instead of a broken-image glyph
/// - missing rating -> rating row simply omitted
/// - no discount -> original price / badge simply omitted
/// - out-of-stock -> dimmed image + "Out of Stock" ribbon, wishlist still works
class BeautyProductCard extends StatelessWidget {
  final BeautyProduct product;
  final VoidCallback? onTap;
  final VoidCallback? onWishlistTap;
  final double width;

  /// Total card height. Kept fixed and explicit (rather than letting the
  /// Column size itself) so every card in a rail is exactly the same
  /// height and can never overflow the rail's fixed-height SizedBox —
  /// regardless of name length, whether a rating/shades row is present, or
  /// the user's device text-scale setting.
  final double height;

  /// Height of the square product image area.
  final double imageHeight;

  const BeautyProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onWishlistTap,
    this.width = 172,
    this.height = 302,
    this.imageHeight = 152,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: BeautyPalette.cardBorder),
          boxShadow: BeautyPalette.cardShadow,
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: imageHeight,
              width: double.infinity,
              child: _ProductImage(product: product, onWishlistTap: onWishlistTap),
            ),
            // Expanded + SingleChildScrollView: the content below the image
            // gets whatever space is left after the image and never forces
            // the outer Column past `height`. In normal cases everything
            // fits without scrolling; it's just a safety net for unusually
            // long names or larger accessibility text sizes.
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (product.brand.isNotEmpty)
                      Text(
                        product.brand.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.6,
                          color: BeautyPalette.charcoalSoft,
                        ),
                      ),
                    const SizedBox(height: 3),
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                        color: BeautyPalette.charcoal,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (product.rating != null) _RatingRow(product: product),
                    if (product.rating != null) const SizedBox(height: 6),
                    _PriceRow(product: product),
                    if (product.shades.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _ShadeRow(shades: product.shades),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  final BeautyProduct product;
  final VoidCallback? onWishlistTap;

  const _ProductImage({required this.product, this.onWishlistTap});

  @override
  Widget build(BuildContext context) {
    // No AspectRatio here: the parent now gives this widget an exact
    // height via SizedBox (see BeautyProductCard), so we just fill it.
    return Stack(
      fit: StackFit.expand,
      children: [
          ColoredBox(
            color: BeautyPalette.ivory,
            child: Opacity(
              opacity: product.inStock ? 1 : 0.45,
              child: _SmartImage(path: product.imageUrl),
            ),
          ),
          // Discount badge
          if (product.hasDiscount)
            Positioned(
              top: 10,
              left: 10,
              child: _Badge(
                text: '-${product.discountPercent}%',
                background: BeautyPalette.sale,
              ),
            ),
          // New badge (only if not already showing a discount, to avoid clutter)
          if (product.isNew && !product.hasDiscount)
            Positioned(
              top: 10,
              left: 10,
              child: _Badge(
                text: 'NEW',
                background: BeautyPalette.charcoal,
              ),
            ),
          // Wishlist
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: onWishlistTap,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  product.isWishlisted
                      ? Icons.favorite
                      : Icons.favorite_border,
                  size: 16,
                  color: product.isWishlisted
                      ? BeautyPalette.sale
                      : BeautyPalette.charcoalSoft,
                ),
              ),
            ),
          ),
          // Out of stock ribbon
          if (!product.inStock)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                color: BeautyPalette.charcoal.withOpacity(0.85),
                padding: const EdgeInsets.symmetric(vertical: 5),
                alignment: Alignment.center,
                child: const Text(
                  'OUT OF STOCK',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

/// Loads asset or network images and falls back to a soft placeholder icon
/// instead of Flutter's default broken-image glyph.
class _SmartImage extends StatelessWidget {
  final String path;
  const _SmartImage({required this.path});

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) return _placeholder();
    final isNetwork = path.startsWith('http');
    final image = isNetwork
        ? Image.network(path, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _placeholder())
        : Image.asset(path, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _placeholder());
    return image;
  }

  Widget _placeholder() {
    return Container(
      color: BeautyPalette.blush,
      alignment: Alignment.center,
      child: const Icon(
        Icons.spa_outlined,
        color: BeautyPalette.roseGoldDark,
        size: 30,
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color background;
  const _Badge({required this.text, required this.background});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _RatingRow extends StatelessWidget {
  final BeautyProduct product;
  const _RatingRow({required this.product});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star_rounded, size: 15, color: BeautyPalette.gold),
        const SizedBox(width: 3),
        Text(
          product.rating!.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: BeautyPalette.charcoal,
          ),
        ),
        if (product.reviewCount > 0) ...[
          const SizedBox(width: 3),
          Text(
            '(${product.reviewCount})',
            style: const TextStyle(fontSize: 11, color: BeautyPalette.charcoalSoft),
          ),
        ],
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  final BeautyProduct product;
  const _PriceRow({required this.product});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          '₹${product.price.toStringAsFixed(0)}',
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: BeautyPalette.charcoal,
          ),
        ),
        if (product.hasDiscount) ...[
          const SizedBox(width: 6),
          Text(
            '₹${product.originalPrice!.toStringAsFixed(0)}',
            style: const TextStyle(
              fontSize: 12,
              color: BeautyPalette.charcoalSoft,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      ],
    );
  }
}

class _ShadeRow extends StatelessWidget {
  final List<Color> shades;
  const _ShadeRow({required this.shades});

  @override
  Widget build(BuildContext context) {
    final visible = shades.take(5).toList();
    final overflow = shades.length - visible.length;
    return Row(
      children: [
        ...visible.map(
          (c) => Container(
            margin: const EdgeInsets.only(right: 6),
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: c,
              shape: BoxShape.circle,
              border: Border.all(color: BeautyPalette.cardBorder, width: 1),
            ),
          ),
        ),
        if (overflow > 0)
          Text(
            '+$overflow',
            style: const TextStyle(fontSize: 10.5, color: BeautyPalette.charcoalSoft),
          ),
      ],
    );
  }
}