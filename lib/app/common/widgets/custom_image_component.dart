import 'package:cached_network_image/cached_network_image.dart';
import 'package:octo_image/octo_image.dart';
import 'package:flutter/material.dart';
import '/path.dart';

class CustomGlobalImageComponent extends StatelessWidget {
  const CustomGlobalImageComponent({
    super.key,
    required this.urlImage,
    this.customImgBuilder = false,
    this.isImageAsset = false,
    this.radius = 8,
    this.imgBuilder,
    this.width,
    this.height,
  }) : assert(
          !(customImgBuilder && imgBuilder == null),
          'imgBuilder cannot be null when customImgBuilder is true',
        );

  final bool isImageAsset;
  final String urlImage;

  final double? width;
  final double? height;
  final double radius;

  final bool customImgBuilder;

  final Widget Function(BuildContext, Widget)? imgBuilder;

  @override
  Widget build(BuildContext context) {
    return OctoImage(
      imageBuilder: !customImgBuilder
          ? (context, child) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: child,
              );
            }
          : imgBuilder,
      image: isImageAsset ? AssetImage(urlImage) : CachedNetworkImageProvider(urlImage),
      fit: BoxFit.cover,
      width: width,
      height: height,
      placeholderFadeInDuration: const Duration(milliseconds: 100),
      fadeInDuration: const Duration(milliseconds: 100),
      fadeOutDuration: const Duration(milliseconds: 100),
      placeholderBuilder: (context) {
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: ColorConstant.athensGray,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      },
    );
  }
}
