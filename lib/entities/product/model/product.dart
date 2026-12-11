import '../../../shared/model/image_region.dart';
import '../../../shared/format/format_rubles.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.weightGrams,
    required this.priceKopecks,
    this.description,
    this.producer,
    this.nutrition,
    this.image,
    this.imageAsset,
    this.compositionAndStorage,
  }) : assert(weightGrams > 0),
       assert(priceKopecks >= 0),
       assert(image == null || imageAsset == null);

  final String id;
  final String name;
  final int weightGrams;
  final int priceKopecks;
  final String? description;
  final String? producer;
  final ({String energy, String fat, String protein, String carbs})? nutrition;
  final ImageRegion? image;
  final String? imageAsset;
  final String? compositionAndStorage;

  String get priceLabel => formatRubles(priceKopecks);
}
