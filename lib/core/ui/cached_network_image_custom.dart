import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CachedNetworkImageCustom extends StatelessWidget {
  const CachedNetworkImageCustom({
    super.key,
    this.url,
    this.shape = BoxShape.rectangle,
    this.boxFit = BoxFit.cover,
    this.height,
    this.width,
    this.httpHeaders,
  });

  final String? url;
  final BoxShape shape;
  final BoxFit boxFit;
  final double? height;
  final double? width;
  final Map<String, String>? httpHeaders;

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) {
      return placeAndError();
    }

    return CachedNetworkImage(
      imageUrl: url!,
      height: height,
      width: width,
      // memCacheWidth: ResponsiveUiConfig.memCache,
      // memCacheHeight: ResponsiveUiConfig.memCache,
      httpHeaders: httpHeaders,
      imageBuilder: (context, imageProvider) => Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          shape: shape,
          image: DecorationImage(image: imageProvider, fit: boxFit),
        ),
      ),
      placeholder: (_, __) => placeAndError(),
      errorWidget: (_, __, ___) => placeAndError(),
    );
  }

  Widget placeAndError() {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(shape: shape, color: Colors.grey),
      child: const Center(child: Icon(Icons.image, color: Colors.white, size: 32)),
    );
  }
}
