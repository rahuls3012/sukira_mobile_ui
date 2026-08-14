import 'package:flutter/material.dart';
import 'package:sukira_ecom/constants/appcolors.dart';
import 'package:sukira_ecom/constants/app_radius.dart';
import 'package:sukira_ecom/constants/app_typography.dart';

enum AppButtonVariant { primary, secondary, outline }

/// Shared button component so every CTA in the app (Login, Add to Cart,
/// Checkout, Logout, etc.) looks and behaves consistently, instead of each
/// screen building its own MaterialButton/ElevatedButton/Container.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool fullWidth;
  final IconData? icon;
  final double height;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
    this.height = 56,
  });

  @override
  Widget build(BuildContext context) {
    final Widget child = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: variant == AppButtonVariant.outline
                  ? AppColors.textPrimary
                  : AppColors.textOnDark,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: _foregroundColor),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: AppTypography.button.copyWith(color: _foregroundColor),
              ),
            ],
          );

    final button = switch (variant) {
      AppButtonVariant.primary => ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.ctaBlack,
            minimumSize: Size(fullWidth ? double.infinity : 0, height),
            shape: RoundedRectangleBorder(borderRadius: AppRadius.mdBR),
            elevation: 0,
          ),
          child: child,
        ),
      AppButtonVariant.secondary => ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            minimumSize: Size(fullWidth ? double.infinity : 0, height),
            shape: RoundedRectangleBorder(borderRadius: AppRadius.mdBR),
            elevation: 0,
          ),
          child: child,
        ),
      AppButtonVariant.outline => OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            minimumSize: Size(fullWidth ? double.infinity : 0, height),
            shape: RoundedRectangleBorder(borderRadius: AppRadius.mdBR),
            side: const BorderSide(color: AppColors.ctaBlack, width: 1.5),
          ),
          child: child,
        ),
    };

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }

  Color get _foregroundColor => variant == AppButtonVariant.outline
      ? AppColors.textPrimary
      : AppColors.textOnDark;
}
