import 'package:material_ui/material_ui.dart';

import '../../../shared/theme/app_colors.dart';
import '../model/product.dart';
import 'product_image.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onOpen,
    required this.onAdd,
    this.onRemove,
    this.quantity = 0,
    this.isNew = false,
  });

  final Product product;
  final VoidCallback onOpen;
  final VoidCallback onAdd;
  final VoidCallback? onRemove;
  final int quantity;
  final bool isNew;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ProductImage(product: product),
                  if (quantity > 0)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: const Color(0x55000000),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          '$quantity',
                          style: const TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  if (isNew)
                    Positioned(
                      left: 8,
                      top: 8,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          child: Text(
                            'Новинка',
                            style: TextStyle(
                              color: AppColors.raspberry,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
              child: Text.rich(
                TextSpan(
                  text: product.name,
                  children: [
                    TextSpan(
                      text: ' ${product.weightGrams} г',
                      style: const TextStyle(color: Color(0xFFA6A6A6)),
                    ),
                  ],
                ),
                style: const TextStyle(fontSize: 12, height: 1.15),
              ),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
        child: SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                product.priceLabel,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (quantity > 0 && onRemove != null)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.raspberry,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _QuantityButton(
                        label: 'Уменьшить: ${product.name}',
                        icon: Icons.remove,
                        onPressed: onRemove!,
                        filled: true,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          '$quantity',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      _QuantityButton(
                        label: 'Добавить: ${product.name}',
                        icon: Icons.add,
                        onPressed: onAdd,
                        filled: true,
                      ),
                    ],
                  ),
                )
              else
                _QuantityButton(
                  label: 'Добавить: ${product.name}',
                  icon: Icons.add,
                  onPressed: onAdd,
                ),
            ],
          ),
        ),
      ),
    ],
  );
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.filled = false,
  });
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool filled;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: label,
    onPressed: onPressed,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints.tightFor(width: 32, height: 32),
    style: IconButton.styleFrom(
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      minimumSize: const Size.square(32),
      maximumSize: const Size.square(32),
      fixedSize: const Size.square(32),
      padding: EdgeInsets.zero,
      backgroundColor: filled ? Colors.transparent : AppColors.soft,
      foregroundColor: filled ? Colors.white : AppColors.ink,
    ),
    icon: Icon(icon, size: 22),
  );
}
