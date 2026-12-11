import 'package:flutter/painting.dart';

//настройка картинки товара
class ImageRegion {
  const ImageRegion({
    required this.asset,
    required this.sourceSize,
    required this.rect,
  });
  final String asset;
  final Size sourceSize;
  final Rect rect;
}
