import 'package:flutter/material.dart';

class CommonToast {
  CommonToast._();

  static void show(
    BuildContext context, {
    required String message,
    ToastType type = ToastType.info,
  }) {
    final Color backgroundColor;
    final IconData icon;

    switch (type) {
      case ToastType.success:
        backgroundColor = Colors.green;
        icon = Icons.check_circle_outline;
        break;

      case ToastType.error:
        backgroundColor = Colors.red;
        icon = Icons.error_outline;
        break;

      case ToastType.warning:
        backgroundColor = Colors.orange;
        icon = Icons.warning_amber_rounded;
        break;

      case ToastType.info:
        backgroundColor = const Color(0xFF3E7BF2);
        icon = Icons.info_outline;
        break;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: backgroundColor,
          duration: const Duration(seconds: 3),
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Row(
            children: [
              Icon(
                icon,
                color: Colors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  static void success(BuildContext context, String message) {
    show(
      context,
      message: message,
      type: ToastType.success,
    );
  }

  static void error(BuildContext context, String message) {
    show(
      context,
      message: message,
      type: ToastType.error,
    );
  }

  static void warning(BuildContext context, String message) {
    show(
      context,
      message: message,
      type: ToastType.warning,
    );
  }

  static void info(BuildContext context, String message) {
    show(
      context,
      message: message,
      type: ToastType.info,
    );
  }
}

enum ToastType {
  success,
  error,
  warning,
  info,
}