import 'dart:async';

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_colors.dart';
import 'dimensions.dart';

class ImageUtils {
  // Load network image with error and loading placeholders
  static Widget loadNetworkImage(
    String? imageUrl, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return _buildPlaceholder(
        width: width,
        height: height,
        borderRadius: borderRadius,
        child: errorWidget ?? _buildErrorWidget(),
      );
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(Dimensions.defaultBorderRadius),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => placeholder ?? _buildShimmerPlaceholder(width, height, borderRadius),
        errorWidget: (context, url, error) =>
            errorWidget ?? _buildErrorWidget(width: width, height: height, borderRadius: borderRadius),
        memCacheWidth: width?.toInt(),
        memCacheHeight: height?.toInt(),
      ),
    );
  }

  // Load asset image with error and loading placeholders
  static Widget loadAssetImage(
    String assetPath, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    BorderRadius? borderRadius,
    Color? color,
  }) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(Dimensions.defaultBorderRadius),
      child: Image.asset(
        assetPath,
        width: width,
        height: height,
        fit: fit,
        color: color,
        errorBuilder: (context, error, stackTrace) => _buildErrorWidget(
          width: width,
          height: height,
          borderRadius: borderRadius,
        ),
      ),
    );
  }

  // Build a circular avatar with network image
  static Widget circularAvatar(
    String? imageUrl, {
    double radius = 24.0,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.surface,
      child: imageUrl != null && imageUrl.isNotEmpty
          ? ClipOval(
              child: loadNetworkImage(
                imageUrl,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                placeholder: placeholder,
                errorWidget: errorWidget,
              ),
            )
          : _buildDefaultAvatar(radius: radius),
    );
  }

  // Get image provider for advanced usage
  static ImageProvider getImageProvider(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return const AssetImage('assets/images/placeholder.png');
    }
    if (imageUrl.startsWith('http')) {
      return CachedNetworkImageProvider(imageUrl);
    } else if (imageUrl.startsWith('assets/')) {
      return AssetImage(imageUrl);
    } else {
      return const AssetImage('assets/images/placeholder.png');
    }
  }

  // Build a shimmer placeholder
  static Widget _buildShimmerPlaceholder(double? width, double? height, BorderRadius? borderRadius) {
    return _buildPlaceholder(
      width: width,
      height: height,
      borderRadius: borderRadius,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          color: Colors.white,
          width: width,
          height: height,
        ),
      ),
    );
  }

  // Build an error widget
  static Widget _buildErrorWidget({double? width, double? height, BorderRadius? borderRadius}) {
    return _buildPlaceholder(
      width: width,
      height: height,
      borderRadius: borderRadius,
      child: const Icon(Icons.broken_image, color: Colors.grey, size: 36.0),
    );
  }

  // Build a placeholder container
  static Widget _buildPlaceholder({
    double? width,
    double? height,
    BorderRadius? borderRadius,
    required Widget child,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: borderRadius ?? BorderRadius.circular(Dimensions.defaultBorderRadius),
      ),
      child: Center(child: child),
    );
  }

  // Build a default avatar
  static Widget _buildDefaultAvatar({required double radius}) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.person,
        size: radius,
        color: AppColors.primary,
      ),
    );
  }

  // Get image size without loading the entire image
  static Future<Size> getImageSize(String imageUrl) async {
    try {
      final Image image;
      if (imageUrl.startsWith('http')) {
        image = Image.network(imageUrl);
      } else if (imageUrl.startsWith('assets/')) {
        image = Image.asset(imageUrl);
      } else {
        throw Exception('Unsupported image source');
      }

      final Completer<Size> completer = Completer<Size>();
      image.image.resolve(const ImageConfiguration()).addListener(
        ImageStreamListener(
          (ImageInfo info, bool _) {
            completer.complete(Size(
              info.image.width.toDouble(),
              info.image.height.toDouble(),
            ));
          },
          onError: (exception, stackTrace) {
            completer.completeError(exception, stackTrace);
          },
        ),
      );
      return await completer.future;
    } catch (e) {
      return const Size(0, 0);
    }
  }
}
