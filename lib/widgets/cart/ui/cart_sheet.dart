import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../entities/product/product.dart';
import '../../../features/cart/cart.dart';
import '../../../shared/format/format_rubles.dart';
import '../../../shared/theme/app_colors.dart';
import '../../product_grid/product_grid.dart';

Future<void> showCart(BuildContext context) => Navigator.of(context).push<void>(
  MaterialPageRoute(fullscreenDialog: true, builder: (_) => const _CartPage()),
);

class _CartPage extends ConsumerWidget {
  const _CartPage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final controller = ref.read(cartProvider.notifier);
    final lines = [...cart.lines];
    final thigh = lines.indexWhere(
      (line) => line.product.id == 'chicken-thigh',
    );
    if (thigh > 0) lines.insert(0, lines.removeAt(thigh));

    const demoDeliveryKopecks = 4900;
    final total = formatRubles(cart.totalKopecks);
    final payable = formatRubles(cart.totalKopecks + demoDeliveryKopecks);
    final points = cart.totalKopecks ~/ 5000;
    final recommendations = ref
        .watch(newProductsProvider)
        .where(
          (product) =>
              const {
                'chicken-caesar',
                'potatoes',
                'greek-salad',
                'donuts',
              }.contains(product.id) &&
              cart.quantityFor(product.id) == 0,
        )
        .take(4)
        .toList();
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        bottom: false,
        child: ListView(
          key: const ValueKey('cart-sheet'),
          padding: EdgeInsets.only(
            bottom: MediaQuery.paddingOf(context).bottom + 106,
          ),
          children: [
            _Panel(
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Доставка',
                          style: TextStyle(color: AppColors.muted),
                        ),
                        Text(
                          'Комсомольский пр-кт, 67',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.filled(
                    tooltip: 'Закрыть корзину',
                    onPressed: () => Navigator.pop(context),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.soft,
                      foregroundColor: AppColors.muted,
                    ),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            if (cart.lines.isEmpty)
              _Panel(
                child: Column(
                  children: [
                    const Text('Корзина пока пуста'),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('К покупкам'),
                    ),
                  ],
                ),
              )
            else ...[
              _Panel(
                child: Column(
                  children: [
                    for (final line in lines)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _CartItem(
                          line: line,
                          onAdd: () => controller.increment(line.product.id),
                          onRemove: () => controller.decrement(line.product.id),
                        ),
                      ),
                    TextField(
                      minLines: 1,
                      maxLines: 2,
                      decoration: _field('Комментарий к заказу'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const _Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionTitle('Выберите время доставки'),
                    SizedBox(height: 10),
                    _DeliveryPreview(),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Подробности чека',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Expanded(child: Text('Итого')),
                        Text(
                          total,
                          key: const ValueKey('cart-total'),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    _ReceiptRow('Доставка', formatRubles(demoDeliveryKopecks)),
                    _ReceiptRow('Будет начислено', '$points ✿', accent: true),
                    const SizedBox(height: 14),
                    const _SectionTitle('Способы оплаты'),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () => _demoMessage(context),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(54, 42),
                        side: const BorderSide(color: AppColors.soft),
                      ),
                      child: const Icon(Icons.add, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _SectionTitle('Промокод'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: _field('Введите промокод'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () => _demoMessage(context),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFF17E9F),
                          ),
                          child: const Text('Применить'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (recommendations.isNotEmpty) ...[
                const SizedBox(height: 8),
                _Panel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _SectionTitle('Персональные рекомендации'),
                      const SizedBox(height: 12),
                      ProductGrid(
                        products: recommendations,
                        showNewBadge: false,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
      extendBody: true,
      bottomNavigationBar: cart.lines.isEmpty
          ? null
          : DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00FFFFFF), Colors.white],
                  stops: [0, .55],
                ),
              ),
              child: SafeArea(
                minimum: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                child: FilledButton(
                  onPressed: () => _demoMessage(context),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(54),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        payable,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Text('Добавить способ оплаты'),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

void _demoMessage(BuildContext context) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(const SnackBar(content: Text('В демо заказ не оформляется')));
}

InputDecoration _field(String hint) => InputDecoration(
  hintText: hint,
  hintStyle: const TextStyle(color: Color(0xFFA8A8A8)),
  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: const BorderSide(color: Color(0xFFDCDCDC)),
  ),
);

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
  );
}

class _ReceiptRow extends StatelessWidget {
  const _ReceiptRow(this.label, this.value, {this.accent = false});
  final String label;
  final String value;
  final bool accent;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 5),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(value),
      ],
    ),
  );
}

class _DeliveryPreview extends StatefulWidget {
  const _DeliveryPreview();
  @override
  State<_DeliveryPreview> createState() => _DeliveryPreviewState();
}

class _DeliveryPreviewState extends State<_DeliveryPreview> {
  bool _soon = true;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.soft,
      borderRadius: BorderRadius.circular(26),
    ),
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          for (final (label, soon) in const [
            ('За 90 минут', true),
            ('В другое время', false),
          ])
            Expanded(
              child: TextButton(
                onPressed: () => setState(() => _soon = soon),
                style: TextButton.styleFrom(
                  backgroundColor: _soon == soon
                      ? AppColors.raspberry
                      : Colors.transparent,
                  foregroundColor: _soon == soon
                      ? Colors.white
                      : AppColors.muted,
                  minimumSize: const Size(0, 40),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(label, textAlign: TextAlign.center),
              ),
            ),
        ],
      ),
    ),
  );
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(28),
    child: Padding(padding: const EdgeInsets.all(16), child: child),
  );
}

class _CartItem extends StatelessWidget {
  const _CartItem({
    required this.line,
    required this.onAdd,
    required this.onRemove,
  });
  final CartLine line;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox.square(
        dimension: 86,
        child: ProductImage(product: line.product),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 86),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: line.product.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  children: [
                    TextSpan(
                      text: ' ${line.product.weightGrams} г',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      formatRubles(line.totalKopecks),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.raspberry,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _Step(
                            icon: Icons.remove,
                            label: 'Уменьшить количество',
                            action: onRemove,
                          ),
                          Text(
                            '${line.quantity}',
                            style: const TextStyle(color: Colors.white),
                          ),
                          _Step(
                            icon: Icons.add,
                            label: 'Увеличить количество',
                            action: onAdd,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

class _Step extends StatelessWidget {
  const _Step({required this.icon, required this.label, required this.action});
  final IconData icon;
  final String label;
  final VoidCallback action;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: label,
    onPressed: action,
    constraints: const BoxConstraints.tightFor(width: 45, height: 32),
    style: IconButton.styleFrom(
      minimumSize: const Size(45, 32),
      maximumSize: const Size(45, 32),
      fixedSize: const Size(45, 32),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: EdgeInsets.zero,
    ),
    padding: EdgeInsets.zero,
    icon: Icon(icon, size: 20, color: Colors.white),
  );
}
