import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../entities/product/product.dart';
import '../../features/cart/cart.dart';
import '../../shared/model/frame_artwork.dart';
import '../../shared/ui/region_image.dart';
import '../product_details/product_details.dart';

class ProductGrid extends ConsumerWidget {
  const ProductGrid({
    super.key,
    required this.products,
    this.showPromo = false,
    this.showNewArrivals = false,
    this.showNewBadge = true,
  });
  final List<Product> products;
  final bool showPromo;
  final bool showNewArrivals;
  final bool showNewBadge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final controller = ref.read(cartProvider.notifier);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth < 270
            ? constraints.maxWidth
            : (constraints.maxWidth - 8) / 2;
        return Wrap(
          crossAxisAlignment: WrapCrossAlignment.start,
          spacing: 8,
          runSpacing: 20,
          children: [
            if (showNewArrivals)
              SizedBox(
                width: width,
                child: AspectRatio(
                  aspectRatio: .69,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: const Stack(
                      fit: StackFit.expand,
                      children: [
                        RegionImage(region: FrameArtwork.newArrivals),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.center,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Color(0xAA3E2005)],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 12,
                          right: 12,
                          bottom: 12,
                          child: Text(
                            'Ещё больше новинок',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            for (var index = 0; index < products.length; index++) ...[
              SizedBox(
                width: width,
                child: ProductCard(
                  product: products[index],
                  quantity: cart.quantityFor(products[index].id),
                  isNew: showNewBadge && index == 1,
                  onOpen: () => showProductDetails(context, products[index]),
                  onAdd: () => controller.add(products[index]),
                  onRemove: () => controller.decrement(products[index].id),
                ),
              ),
              if (showPromo && index == 2)
                SizedBox(
                  width: width,
                  child: AspectRatio(
                    aspectRatio: .65,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: const Stack(
                        fit: StackFit.expand,
                        children: [
                          RegionImage(region: FrameArtwork.promo),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.center,
                                end: Alignment.bottomCenter,
                                colors: [Colors.transparent, Color(0xB9000000)],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 12,
                            right: 12,
                            bottom: 10,
                            child: Text(
                              'Рекламный баннер',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ],
        );
      },
    );
  }
}
