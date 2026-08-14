import 'package:flutter/material.dart';
import 'package:sukira_ecom/constants/appcolors.dart';
import 'package:sukira_ecom/constants/app_typography.dart';
import 'package:sukira_ecom/widget/common/app_button.dart';

/// Shared error-state, for failed loads (e.g. once a real API layer is
/// added). The original screens had no error handling at all since data
/// was hardcoded — this gives future network/service calls a consistent
/// failure UI with a retry action.
class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorState({
    super.key,
    this.message = 'Something went wrong. Please try again.',
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: AppColors.errorBg,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                size: 40,
                color: AppColors.error,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              message,
              style: AppTypography.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              AppButton(label: 'Retry', onPressed: onRetry, fullWidth: false),
            ],
          ],
        ),
      ),
    );
  }
}
