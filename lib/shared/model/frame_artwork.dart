import 'package:flutter/painting.dart';

import 'image_region.dart';

abstract final class FrameArtwork {
  static const chickenThigh = ImageRegion(
    asset: 'assets/artwork/chickenThigh.png',
    sourceSize: Size(62, 63),
    rect: Rect.fromLTWH(0, 0, 62, 63),
  );
  static const meatballs = ImageRegion(
    asset: 'assets/artwork/meatballs.png',
    sourceSize: Size(529, 529),
    rect: Rect.fromLTWH(0, 0, 529, 529),
  );
  static const chickenCaesar = ImageRegion(
    asset: 'assets/artwork/chickenCaesar.png',
    sourceSize: Size(125, 124),
    rect: Rect.fromLTWH(0, 0, 125, 124),
  );
  static const potatoes = ImageRegion(
    asset: 'assets/artwork/potatoes.png',
    sourceSize: Size(124, 124),
    rect: Rect.fromLTWH(0, 0, 124, 124),
  );
  static const greekSalad = ImageRegion(
    asset: 'assets/artwork/greekSalad.png',
    sourceSize: Size(125, 124),
    rect: Rect.fromLTWH(0, 0, 125, 124),
  );
  static const donuts = ImageRegion(
    asset: 'assets/artwork/donuts.png',
    sourceSize: Size(124, 124),
    rect: Rect.fromLTWH(0, 0, 124, 124),
  );
  static const caesar = ImageRegion(
    asset: 'assets/artwork/caesar.png',
    sourceSize: Size(424, 424),
    rect: Rect.fromLTWH(0, 0, 424, 424),
  );
  static const newArrivals = ImageRegion(
    asset: 'assets/artwork/newArrivals.png',
    sourceSize: Size(424, 490),
    rect: Rect.fromLTWH(0, 0, 424, 490),
  );
  static const hero = ImageRegion(
    asset: 'assets/artwork/hero.png',
    sourceSize: Size(390, 315),
    rect: Rect.fromLTWH(0, 0, 390, 315),
  );
  static const balance = ImageRegion(
    asset: 'assets/artwork/balance.png',
    sourceSize: Size(112, 107),
    rect: Rect.fromLTWH(0, 0, 112, 107),
  );
  static const soup = ImageRegion(
    asset: 'assets/artwork/soup.png',
    sourceSize: Size(172, 151),
    rect: Rect.fromLTWH(0, 0, 172, 151),
  );

  static const cheese = ImageRegion(
    asset: 'assets/artwork/cheese.png',
    sourceSize: Size(1170, 790),
    rect: Rect.fromLTWH(0, 0, 1170, 790),
  );
  static const promo = ImageRegion(
    asset: 'assets/artwork/promo.png',
    sourceSize: Size(173, 211),
    rect: Rect.fromLTWH(0, 0, 173, 211),
  );
  static const searchEmpty = ImageRegion(
    asset: 'assets/artwork/searchEmpty.png',
    sourceSize: Size(78, 76),
    rect: Rect.fromLTWH(0, 0, 78, 76),
  );
  static ImageRegion category(int index) {
    final height = index >= 9 ? 111.0 : 294.0;
    return ImageRegion(
      asset: 'assets/artwork/category-$index.png',
      sourceSize: Size(342, height),
      rect: Rect.fromLTWH(0, 0, 342, height),
    );
  }
}
