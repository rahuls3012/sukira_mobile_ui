import 'package:flutter/material.dart';
import 'package:sukira_ecom/constants/appcolors.dart';
import 'package:sukira_ecom/constants/app_radius.dart';
import 'package:sukira_ecom/constants/app_typography.dart';

/// Consistent star-rating pill, replacing the slightly different
/// star+rating Row markup repeated in Productcard, BestSellerSection and
/// ProductDetailsPage.
class RatingBadge extends StatelessWidget {
  final double rating;
  final int? reviewCount;
  final bool filled;

  const RatingBadge({
    super.key,
    required this.rating,
    this.reviewCount,
    this.filled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: filled ? AppColors.surfaceAlt : Colors.transparent,
        borderRadius: AppRadius.pillBR,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: AppColors.star, size: 14),
          const SizedBox(width: 3),
          Text(rating.toStringAsFixed(1), style: AppTypography.labelSmall),
          if (reviewCount != null) ...[
            const SizedBox(width: 3),
            Text('($reviewCount)', style: AppTypography.caption),
          ],
        ],
      ),
    );
  }
}
