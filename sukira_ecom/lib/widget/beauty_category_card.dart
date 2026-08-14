import 'package:flutter/material.dart';
import '../constants/beauty_palette.dart';
import '../models/beauty_models.dart';

class BeautyCategoryCard extends StatelessWidget {
  final BeautyCategory category;
  final VoidCallback? onTap;

  const BeautyCategoryCard({super.key, required this.category, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              color: category.tint,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: BeautyPalette.cardShadow,
            ),
            child: ClipOval(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Image.asset(
                  category.imageAsset,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.spa_outlined,
                    color: BeautyPalette.roseGoldDark,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 78,
            child: Text(
              category.title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: BeautyPalette.charcoal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
