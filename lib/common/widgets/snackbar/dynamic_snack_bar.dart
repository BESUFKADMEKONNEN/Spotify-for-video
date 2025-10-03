import 'package:flutter/material.dart';

enum SnackBarType { success, error, info }

class DynamicSnackbar {
  static SnackBar buildSnackBar({
    required String message,
    SnackBarType type = SnackBarType.info,
  }) {
    Color bgColor;

    switch (type) {
      case SnackBarType.success:
        bgColor = Colors.green.withValues(alpha: .7);
        break;
      case SnackBarType.error:
        bgColor = Colors.red.withValues(alpha: .7);
        break;
      default:
        bgColor = Colors.grey.shade800.withValues(alpha: .7);
    }

    return SnackBar(
      content: Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
      backgroundColor: bgColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}
