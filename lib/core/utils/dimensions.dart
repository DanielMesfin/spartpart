import 'package:flutter/material.dart';

class Dimensions {
  // Padding and margin sizes
  static const double sizeExtraSmall = 4.0;
  static const double sizeSmall = 8.0;
  static const double sizeMedium = 16.0;
  static const double sizeLarge = 24.0;
  static const double sizeExtraLarge = 32.0;
  static const double sizeXXL = 48.0;
  static const double sizeXXXL = 64.0;

  // App default padding
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double defaultBorderRadiusSmall = 8.0;
  static const double defaultBorderRadiusLarge = 16.0;
  static const double defaultBorderRadiusExtraLarge = 24.0;

  // App bar height
  static const double appBarHeight = 56.0;

  // Icon sizes
  static const double iconSizeExtraSmall = 12.0;
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeExtraLarge = 48.0;

  // Button sizes
  static const double buttonHeight = 48.0;
  static const double buttonRadius = 8.0;
  static const double buttonWidth = 120.0;
  static const double buttonElevation = 2.0;

  // Input field
  static const double inputFieldRadius = 8.0;
  static const double inputFieldHeight = 52.0;
  static const double inputFieldSpacing = 16.0;

  // Card sizes
  static const double cardRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double cardElevationHover = 4.0;

  // Image sizes
  static const double imageThumbSize = 80.0;
  static const double imageSmallSize = 120.0;
  static const double imageMediumSize = 200.0;
  static const double imageLargeSize = 300.0;

  // Animation durations
  static const Duration animationDuration = Duration(milliseconds: 200);
  static const Duration longAnimationDuration = Duration(milliseconds: 400);
  
  // Responsive breakpoints
  static const double mobileWidth = 600.0;
  static const double tabletWidth = 900.0;
  static const double desktopWidth = 1200.0;

  // Get responsive padding
  static EdgeInsets getPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopWidth) {
      return const EdgeInsets.symmetric(horizontal: 48.0, vertical: 16.0);
    } else if (width >= tabletWidth) {
      return const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0);
    } else {
      return const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0);
    }
  }

  // Get responsive margin
  static EdgeInsets getMargin(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopWidth) {
      return const EdgeInsets.symmetric(horizontal: 48.0, vertical: 16.0);
    } else if (width >= tabletWidth) {
      return const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0);
    } else {
      return const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0);
    }
  }

  // Get responsive font size
  static double getResponsiveFontSize(BuildContext context, {double? small, double? medium, double? large}) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopWidth) {
      return large ?? medium ?? small ?? 16.0;
    } else if (width >= tabletWidth) {
      return medium ?? small ?? 16.0;
    } else {
      return small ?? 14.0;
    }
  }

  // Get responsive icon size
  static double getResponsiveIconSize(BuildContext context, {double? small, double? medium, double? large}) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopWidth) {
      return large ?? medium ?? small ?? 24.0;
    } else if (width >= tabletWidth) {
      return medium ?? small ?? 24.0;
    } else {
      return small ?? 20.0;
    }
  }

  // Get responsive height
  static double getResponsiveHeight(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.height * (percentage / 100);
  }

  // Get responsive width
  static double getResponsiveWidth(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * (percentage / 100);
  }

  // Check if device is mobile
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileWidth;
  }

  // Check if device is tablet
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= mobileWidth && 
           MediaQuery.of(context).size.width < desktopWidth;
  }

  // Check if device is desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktopWidth;
  }

  // Get responsive grid count
  static int getGridCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopWidth) {
      return 4;
    } else if (width >= tabletWidth) {
      return 3;
    } else if (width >= mobileWidth) {
      return 2;
    } else {
      return 1;
    }
  }
}
