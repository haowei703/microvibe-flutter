import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:microvibe/core/constants/api_constants.dart';

enum AssetImageDir { icons, nav, images, svgs, svga }

extension AssetImageDirExt on AssetImageDir {
  String join(String fileName) {
    switch (this) {
      case AssetImageDir.icons:
        return 'assets/icons/$fileName';
      case AssetImageDir.nav:
        return 'assets/icons/nav/$fileName';
      case AssetImageDir.images:
        return 'assets/images/$fileName';
      case AssetImageDir.svgs:
        return 'assets/svgs/$fileName';
      case AssetImageDir.svga:
        return 'assets/svga/$fileName';
    }
  }
}

class ImageUtils {
  ImageUtils._();

  static Widget assetsImage(
    String name, {
    AssetImageDir dir = AssetImageDir.icons,
    double scale = 3,
    double? width,
    double? height,
    Color? color,
    BoxFit? fit,
  }) {
    return Image.asset(
      dir.join(name),
      scale: scale,
      width: width,
      height: height,
      color: color,
      gaplessPlayback: true,
      fit: fit,
    );
  }

  static Widget networkImage(
    String url, {
    Key? key,
    double scale = 3,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    url = ApiConstants.normalizeUrl(url);

    if (url.isEmpty) {
      return Center(
        child:
            errorWidget ??
            Icon(
              Icons.error_outline,
              color: Colors.white.withValues(alpha: 0.1),
              size: width != null ? width / 2 : 48,
            ),
      );
    }

    return ExtendedImage.network(
      url,
      key: key,
      width: width,
      height: height,
      fit: fit,
      gaplessPlayback: true,
      loadStateChanged: (state) {
        if (state.extendedImageLoadState == LoadState.loading) {
          return Container(
            width: width,
            height: height,
            alignment: Alignment.center,
            child:
                placeholder ??
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(Colors.white24),
                  ),
                ),
          );
        } else if (state.extendedImageLoadState == LoadState.failed) {
          return Center(
            child:
                errorWidget ??
                Icon(
                  Icons.error_outline,
                  color: Colors.white.withValues(alpha: 0.1),
                  size: width != null ? width / 2 : 48,
                ),
          );
        }
        return null;
      },
    );
  }
}
