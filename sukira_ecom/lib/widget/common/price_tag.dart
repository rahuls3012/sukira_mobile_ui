import 'package:flutter/material.dart';
import 'package:sukira_ecom/constants/appcolors.dart';
import 'package:sukira_ecom/constants/app_typography.dart';

/// Consistent price + strikethrough-original-price + discount% display,
/// replacing the duplicated Row(price, oldPrice) code that previously
/// appeared independently in Productcard, ProductDetailsPage, and
/// CartScreen with slightly different styling each time.
class PriceTag extends StatelessWidget {
  final num price;
  final num? originalPrice;
  final TextStyle? priceStyle;
  final bool showDiscountBadge;

  const PriceTag({
    super.key,
    required this.price,
    this.originalPrice,
    this.priceStyle,
    this.showDiscountBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    final hasDiscount = originalPrice != null && originalPrice! > price;
    final discountPercent = hasDiscount
        ? (((originalPrice! - price) / originalPrice!) * 100).round()
        : 0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('₹${price.toStringAsFixed(price % 1 == 0 ? 0 : 2)}',
            style: priceStyle ?? AppTypography.price),
        if (hasDiscount) ...[
          const SizedBox(width: 6),
          Text(
            '₹${originalPrice!.toStringAsFixed(originalPrice! % 1 == 0 ? 0 : 2)}',
            style: AppTypography.priceStrikethrough,
          ),
        ],
        if (hasDiscount && showDiscountBadge) ...[
          const SizedBox(width: 6),
          Text(
            '$discountPercent% OFF',
            style: AppTypography.labelSmall.copyWith(color: AppColors.success),
          ),
        ],
      ],
    );
  }
}
