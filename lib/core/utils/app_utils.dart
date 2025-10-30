import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import 'dimensions.dart';

class AppUtils {
  // Show a snackbar with custom message and action
  static void showSnackBar({
    required BuildContext context,
    required String message,
    Color? backgroundColor,
    Duration? duration,
    String? actionLabel,
    VoidCallback? onActionPressed,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: backgroundColor ?? AppColors.primary,
        duration: duration ?? const Duration(seconds: 3),
        action: actionLabel != null
            ? SnackBarAction(
                label: actionLabel,
                textColor: Colors.white,
                onPressed: onActionPressed ?? () {},
              )
            : null,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.defaultBorderRadiusSmall),
        ),
      ),
    );
  }

  // Show a loading dialog
  static void showLoadingDialog({
    required BuildContext context,
    String? message,
    bool barrierDismissible = false,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => WillPopScope(
        onWillPop: () async => barrierDismissible,
        child: AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
              if (message != null) ...[
                const SizedBox(height: Dimensions.sizeMedium),
                Text(message),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Show a confirmation dialog
  static Future<bool?> showConfirmDialog({
    required BuildContext context,
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    Color? confirmButtonColor,
  }) async {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText ?? 'Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: confirmButtonColor ?? AppColors.error,
            ),
            child: Text(confirmText ?? 'Confirm'),
          ),
        ],
      ),
    );
  }

  // Copy text to clipboard
  static Future<void> copyToClipboard(String text, {String? successMessage, BuildContext? context}) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (context != null && successMessage != null) {
      showSnackBar(context: context, message: successMessage);
    }
  }

  // Launch URL in browser
  static Future<void> launchExternalUrl(String url, {BuildContext? context}) async {
    final Uri uri;
    try {
      uri = Uri.parse(url);
      if (!uri.hasAbsolutePath) {
        throw const FormatException('Invalid URL');
      }
    } catch (e) {
      if (context != null) {
        showSnackBar(
          context: context,
          message: 'Invalid URL: $url',
          backgroundColor: AppColors.error,
        );
      }
      return;
    }

    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      if (context != null) {
        showSnackBar(
          context: context,
          message: 'Could not launch URL: $e',
          backgroundColor: AppColors.error,
        );
      }
    }
  }

  // Show bottom sheet
  static Future<T?> showBottomSheet<T>({
    required BuildContext context,
    required Widget child,
    bool isScrollControlled = false,
    bool enableDrag = true,
    bool useSafeArea = true,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      enableDrag: enableDrag,
      useSafeArea: useSafeArea,
      backgroundColor: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      elevation: elevation ?? 8.0,
      shape: shape ?? const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Dimensions.defaultBorderRadiusLarge),
        ),
      ),
      builder: (context) => child,
    );
  }

  // Hide keyboard
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  // Format price with currency
  static String formatPrice(num price, {String symbol = 'ETB'}) {
    return '$symbol ${price.toStringAsFixed(2)}';
  }

  // Format date
  static String formatDate(DateTime date, {String format = 'MMM dd, yyyy'}) {
    // Using a simple implementation, you can replace with intl package for more complex formatting
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    
    final day = date.day.toString().padLeft(2, '0');
    final month = months[date.month - 1];
    final year = date.year;
    
    return format
        .replaceAll('dd', day)
        .replaceAll('MMM', month)
        .replaceAll('yyyy', year.toString());
  }

  // Get initials from name
  static String getInitials(String name) {
    final names = name.split(' ');
    if (names.length == 1) return names[0][0].toUpperCase();
    return '${names[0][0]}${names[names.length - 1][0]}'.toUpperCase();
  }

  // Debounce function
  static Function debounce(Function fn, [int milliseconds = 500]) {
    Timer? timer;
    return () {
      timer?.cancel();
      timer = Timer(Duration(milliseconds: milliseconds), () => fn());
    };
  }

  // Throttle function
  static Function throttle(Function fn, [int milliseconds = 500]) {
    bool isThrottled = false;
    return () {
      if (!isThrottled) {
        fn();
        isThrottled = true;
        Timer(Duration(milliseconds: milliseconds), () => isThrottled = false);
      }
    };
  }

  // Check if email is valid
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  // Check if phone number is valid (basic validation)
  static bool isValidPhoneNumber(String phone) {
    final phoneRegex = RegExp(r'^[0-9]{10,15}$');
    return phoneRegex.hasMatch(phone);
  }
}
