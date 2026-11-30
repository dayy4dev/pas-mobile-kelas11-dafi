import 'package:dafi_23/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Displays either a bundled local asset or network food image with sized fallback states.
class FoodImage extends StatelessWidget {
  final String imagePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double borderRadius;

  const FoodImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 10,
  });

  @override
  Widget build(BuildContext context) {
    final bool isAsset = imagePath.startsWith('assets/');

    final Widget imageWidget = isAsset
        ? Image.asset(
            imagePath,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (_, _, _) => _buildFallback(),
          )
        : Image.network(
            imagePath,
            width: width,
            height: height,
            fit: fit,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: width,
                height: height,
                color: AppTheme.surfaceWarm,
                alignment: Alignment.center,
                child: const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            },
            errorBuilder: (_, _, _) => _buildFallback(),
          );

    if (borderRadius <= 0) {
      return imageWidget;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: imageWidget,
    );
  }

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      color: AppTheme.surfaceWarm,
      alignment: Alignment.center,
      child: const Icon(
        Icons.restaurant,
        color: AppTheme.inkSecondary,
        size: 28,
      ),
    );
  }
}
