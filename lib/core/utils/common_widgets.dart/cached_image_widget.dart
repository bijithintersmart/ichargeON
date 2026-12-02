// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CachedImageWidget extends StatelessWidget {
  final String imageUrl;
  final Widget Function(BuildContext, String)? placeholder;
  final Widget Function(BuildContext, String, Object)? errorWidget;
  final Widget Function(BuildContext, ImageProvider<Object>)? imageBuilder;
  final Widget Function(BuildContext, String, DownloadProgress)?
      progressIndicatorBuilder;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final BlendMode? colorBlendMode;
  final Color? color;
  final String? cacheKey;
  final BoxShape shape;

  const CachedImageWidget({
    super.key,
    required this.imageUrl,
    this.placeholder,
    this.errorWidget,
    this.imageBuilder,
    this.progressIndicatorBuilder,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.colorBlendMode,
    this.color,
    this.cacheKey,
    this.shape = BoxShape.rectangle,
  });

  @override
  Widget build(BuildContext context) {
    final useProgress = progressIndicatorBuilder != null;
    final String effectiveCacheKey = cacheKey ?? imageUrl;
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      cacheKey: effectiveCacheKey,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      color: color,
      colorBlendMode: colorBlendMode,
      imageBuilder: imageBuilder ??
          (context, imageProvider) => Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  shape: shape,
                  color: AppColors.darkShade,
                  image: DecorationImage(
                    image: imageProvider,
                    fit: fit,
                  ),
                ),
              ),
      placeholder: useProgress
          ? null
          : (placeholder ??
              (context, url) => Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      shape: shape,
                      color: AppColors.primary.withValues(alpha: .7),
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )),
      progressIndicatorBuilder: useProgress ? progressIndicatorBuilder : null,
      errorWidget: errorWidget ??
          (context, url, error) => Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  shape: shape,
                  color: AppColors.primary.withValues(alpha: .7),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.error_outline, color: AppColors.white),
              ),
    );
  }
}
