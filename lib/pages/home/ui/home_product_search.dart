import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../entities/product/product.dart';
import '../../../features/cart/cart.dart';
import '../../../shared/format/format_rubles.dart';
import '../../../shared/model/frame_artwork.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/ui/region_image.dart';
import '../../../widgets/cart/cart.dart';
import '../../../widgets/product_grid/product_grid.dart';

Future<void> showHomeProductSearch(
  BuildContext context,
  List<Product> products,
) {
  final safeTop = MediaQuery.paddingOf(context).top;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black,
    builder: (_) => AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: Colors.black,
        child: Padding(
          padding: EdgeInsets.only(top: safeTop),
          child: Material(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            clipBehavior: Clip.antiAlias,
            child: _ProductSearch(products: products),
          ),
        ),
      ),
    ),
  );
}

class _ProductSearch extends ConsumerStatefulWidget {
  const _ProductSearch({required this.products});
  final List<Product> products;

  @override
  ConsumerState<_ProductSearch> createState() => _ProductSearchState();
}

class _ProductSearchState extends ConsumerState<_ProductSearch> {
  final _query = TextEditingController();
  final _scroll = ScrollController();
  final _focus = FocusNode();
  Set<String>? _collectionIds;
  @override
  void dispose() {
    _query.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    void openCart() {
      _focus.unfocus();
      showCart(context);
    }

    final words = _query.text.toLowerCase().trim().split(RegExp(r'\s+'));
    final emptyQuery = _query.text.trim().isEmpty;
    final matches = widget.products
        .where(
          (p) =>
              _collectionIds?.contains(p.id) ??
              words.every(p.name.toLowerCase().contains),
        )
        .toList();
    const title = TextStyle(fontSize: 18, fontWeight: FontWeight.w700);
    const picks = [
      (
        'Чистая линейка',
        'Без Е и консервантов',
        'clean',
        {'chicken-thigh', 'chicken-caesar'},
      ),
      (
        'Вкусненького бы...',
        'Десерты, пирожные, торты',
        'desserts',
        {'donuts'},
      ),
      (
        'Не хочется готовить',
        'Любимая готовая еда',
        'ready',
        {'caesar-shrimp-180', 'meatballs', 'potatoes'},
      ),
    ];
    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6, bottom: 14),
            width: 54,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _query,
              focusNode: _focus,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() => _collectionIds = null),
              decoration: InputDecoration(
                hintText: 'Поиск',
                hintStyle: const TextStyle(
                  color: Color(0xFFA8A8A8),
                  fontSize: 16,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: AppColors.muted),
                ),
                suffixIcon: IconButton(
                  tooltip: emptyQuery ? 'Закрыть поиск' : 'Очистить поиск',
                  onPressed: () {
                    if (emptyQuery) {
                      Navigator.pop(context);
                    } else {
                      setState(() {
                        _query.clear();
                        _collectionIds = null;
                      });
                    }
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                ListView(
                  controller: _scroll,
                  padding: EdgeInsets.fromLTRB(
                    16,
                    14,
                    16,
                    (keyboard > 0 ? 0 : bottom) + 76,
                  ),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  children: [
                    if (emptyQuery && widget.products.isNotEmpty) ...[
                      Text('Самое популярное', style: title),
                      const SizedBox(height: 12),
                      for (final (label, subtitle, filename, ids) in picks)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: () => setState(() {
                              _collectionIds = ids;
                              _query.text = label;
                              _focus.unfocus();
                            }),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    'assets/search/$filename.jpg',
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        label,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        subtitle,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: AppColors.muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                    ],
                    if (!emptyQuery && matches.isEmpty) ...[
                      const Row(
                        children: [
                          SizedBox.square(
                            dimension: 76,
                            child: RegionImage(
                              region: FrameArtwork.searchEmpty,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Кажется, здесь ничего нет :с',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (widget.products.isNotEmpty) ...[
                      Text(
                        emptyQuery || matches.isEmpty
                            ? 'Персональные рекомендации'
                            : _collectionIds != null
                            ? _query.text
                            : 'Товары',
                        style: title,
                      ),
                      const SizedBox(height: 10),
                      ProductGrid(
                        products: matches.isEmpty ? widget.products : matches,
                      ),
                    ],
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: keyboard > 0 ? 0 : bottom,
                  child: _SearchActions(
                    onTop: () => _scroll.animateTo(
                      0,
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOut,
                    ),
                    onSearch: _focus.requestFocus,
                    onCart: cart.lines.isEmpty ? null : openCart,
                    total: formatRubles(cart.totalKopecks),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchActions extends StatelessWidget {
  const _SearchActions({
    required this.onTop,
    required this.onSearch,
    required this.onCart,
    required this.total,
  });

  final VoidCallback onTop;
  final VoidCallback onSearch;
  final VoidCallback? onCart;
  final String total;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
    child: Row(
      children: [
        _round('Наверх', Icons.keyboard_arrow_up, onTop),
        const SizedBox(width: 8),
        _round('Клавиатура поиска', Icons.search, onSearch),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: onCart == null
                ? null
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _round(
                        'Доставка',
                        Icons.local_shipping_outlined,
                        onCart!,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: FilledButton.icon(
                          key: const ValueKey('open-search-cart'),
                          onPressed: onCart,
                          style: FilledButton.styleFrom(
                            minimumSize: Size(0, _buttonSize),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          icon: const Icon(
                            Icons.shopping_basket_outlined,
                            size: 22,
                          ),
                          label: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(total, maxLines: 1),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    ),
  );

  static const double _buttonSize = 44;

  Widget _round(String label, IconData icon, VoidCallback action) =>
      IconButton.filled(
        tooltip: label,
        onPressed: action,
        style: IconButton.styleFrom(
          fixedSize: Size.square(_buttonSize),
          backgroundColor: const Color(0xE8827E79),
          foregroundColor: Colors.white,
        ),
        icon: Icon(icon, size: 24),
      );
}
