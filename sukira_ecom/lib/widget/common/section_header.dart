import 'package:flutter/material.dart';
import 'package:sukira_ecom/constants/appcolors.dart';
import 'package:sukira_ecom/constants/app_typography.dart';

/// Consistent "Section Title ... View All" row, used for Best Sellers,
/// New Arrivals, Trending, Recommended For You, Brand Collections, etc.
class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onViewAll;

  const SectionHeader({super.key, required this.title, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTypography.h3),
        if (onViewAll != null)
          TextButton(
            onPressed: onViewAll,
            child: Text(
              'View All',
              style: AppTypography.labelMedium.copyWith(color: AppColors.primary),
            ),
          ),
      ],
    );
  }
}
