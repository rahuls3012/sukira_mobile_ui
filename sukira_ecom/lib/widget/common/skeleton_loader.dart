import 'package:flutter/material.dart';
import 'package:sukira_ecom/constants/appcolors.dart';
import 'package:sukira_ecom/constants/app_radius.dart';

/// A single shimmering placeholder box. Implemented with a plain
/// AnimationController (no external `shimmer` package) so it works without
/// adding a new dependency. If the project's real pubspec.yaml already
/// includes `shimmer`, this can be swapped for that package later.
class SkeletonBox extends StatefulWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const SkeletonBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final opacity = 0.4 + (_controller.value * 0.3);
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: AppColors.surfaceAlt.withOpacity(opacity),
            borderRadius: widget.borderRadius ?? AppRadius.mdBR,
          ),
        );
      },
    );
  }
}

/// A skeleton placeholder matching Productcard's layout, shown while
/// product data is loading.
class SkeletonProductCard extends StatelessWidget {
  const SkeletonProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.lgBR,
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonBox(width: double.infinity, height: 150),
          const SizedBox(height: 12),
          const SkeletonBox(width: 80, height: 10),
          const SizedBox(height: 8),
          const SkeletonBox(width: double.infinity, height: 14),
          const SizedBox(height: 8),
          const SkeletonBox(width: 100, height: 14),
        ],
      ),
    );
  }
}

/// A horizontally-scrolling row of skeleton product cards, matching
/// BestSellerSection's layout while its data loads.
class SkeletonProductRow extends StatelessWidget {
  final int count;
  const SkeletonProductRow({super.key, this.count = 3});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 270,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: count,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, __) => const SizedBox(
          width: 150,
          child: SkeletonProductCard(),
        ),
      ),
    );
  }
}
