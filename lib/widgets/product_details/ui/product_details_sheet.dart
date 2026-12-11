import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../entities/product/product.dart';
import '../../../features/cart/cart.dart';
import '../../../shared/format/format_rubles.dart';
import '../../../shared/theme/app_colors.dart';

Future<void> showProductDetails(BuildContext context, Product product) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: const Color(0xFFF2EDEC),
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (_) => _ProductDetails(product: product),
    );

class _ProductDetails extends ConsumerWidget {
  const _ProductDetails({required this.product});
  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quantity = ref.watch(
      cartProvider.select((cart) => cart.quantityFor(product.id)),
    );
    final controller = ref.read(cartProvider.notifier);
    final bottom = MediaQuery.paddingOf(context).bottom;
    final products = ref.watch(newProductsProvider);
    final recommended = [
      for (final id in const ['chicken-caesar', 'potatoes'])
        ...products.where((item) => item.id == id && item.id != product.id),
      ...products.where(
        (item) =>
            item.id != product.id &&
            item.id != 'chicken-caesar' &&
            item.id != 'potatoes',
      ),
    ].take(2);
    final nutrition = product.nutrition;
    return Stack(
      key: const ValueKey('product-details'),
      children: [
        ListView(
          padding: EdgeInsets.only(bottom: bottom + 88),
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                AspectRatio(
                  aspectRatio: 1.03,
                  child: ProductImage(
                    key: const ValueKey('details-photo'),
                    product: product,
                    radius: 0,
                  ),
                ),
                Positioned(
                  bottom: 18,
                  child: Container(
                    width: 22,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: 54,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.ink,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
            Transform.translate(
              offset: const Offset(0, -8),
              child: Material(
                color: AppColors.background,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18),
                ),
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          text: product.name,
                          children: [
                            TextSpan(
                              text: ' ${product.weightGrams} г',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFFA8A8A8),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        style: const TextStyle(
                          fontSize: 18,
                          height: 1.12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (product.producer case final producer?) ...[
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(32),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x14000000),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'От фермера',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColors.muted,
                                        ),
                                      ),
                                      Text(
                                        producer,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const CircleAvatar(
                                  radius: 20,
                                  backgroundColor: AppColors.soft,
                                  foregroundColor: AppColors.muted,
                                  child: Icon(
                                    Icons.storefront_outlined,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      if (nutrition != null) ...[
                        const Text(
                          'Пищевая ценность на 100 г',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _Nutrition(
                                value: nutrition.energy,
                                label: 'ккал',
                              ),
                            ),
                            Expanded(
                              child: _Nutrition(
                                value: nutrition.fat,
                                label: 'жиры',
                              ),
                            ),
                            Expanded(
                              child: _Nutrition(
                                value: nutrition.protein,
                                label: 'белки',
                              ),
                            ),
                            Expanded(
                              child: _Nutrition(
                                value: nutrition.carbs,
                                label: 'углеводы',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                      if (product.description case final description?) ...[
                        const Text(
                          'Описание',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        childrenPadding: const EdgeInsets.only(bottom: 12),
                        expandedAlignment: Alignment.centerLeft,
                        shape: const Border(),
                        collapsedShape: const Border(),
                        title: const Text(
                          'Состав и хранение',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        children: [
                          Text(
                            product.compositionAndStorage ??
                                'Сведения пока недоступны.',
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 12,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Персональные рекомендации',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final (index, item) in recommended.indexed)
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: index == 0 ? 8 : 0,
                                ),
                                child: ProductCard(
                                  product: item,
                                  onOpen: () =>
                                      showProductDetails(context, item),
                                  onAdd: () => controller.add(item),
                                  onRemove: () => controller.decrement(item.id),
                                  quantity: ref.watch(
                                    cartProvider.select(
                                      (cart) => cart.quantityFor(item.id),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00FFFFFF), Colors.white],
              ),
            ),
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (quantity > 0) ...[
                      IconButton.filled(
                        tooltip: 'Уменьшить количество',
                        onPressed: () => controller.decrement(product.id),
                        icon: const Icon(Icons.remove),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: FilledButton(
                        key: const ValueKey('details-add'),
                        onPressed: () => controller.add(product),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(124, 54),
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        child: Text(
                          quantity == 0
                              ? product.priceLabel
                              : '$quantity × ${formatRubles(quantity * product.priceKopecks)}',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    if (quantity > 0) ...[
                      const SizedBox(width: 8),
                      IconButton.filled(
                        tooltip: 'Увеличить количество',
                        onPressed: () => controller.add(product),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Nutrition extends StatelessWidget {
  const _Nutrition({required this.label, required this.value});
  final String value;
  final String label;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
      Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
    ],
  );
}
