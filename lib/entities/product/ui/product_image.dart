import 'package:material_ui/material_ui.dart';

import '../../../shared/ui/region_image.dart';
import '../model/product.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product, this.radius = 16});
  final Product product;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final asset = product.imageAsset;
    final region = product.image;
    final Widget photo;
    if (asset != null) {
      photo = ExcludeSemantics(child: Image.asset(asset, fit: BoxFit.cover));
    } else if (region != null) {
      photo = RegionImage(region: region);
    } else {
      photo = const Center(
        child: Text('Фото позже', textAlign: TextAlign.center),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: ColoredBox(color: const Color(0xFFF4F0EE), child: photo),
    );
  }
}
