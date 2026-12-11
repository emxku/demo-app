import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../entities/product/product.dart';
import '../../features/cart/cart.dart';
import '../../shared/format/format_rubles.dart';
import '../../shared/model/frame_artwork.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/ui/floating_actions.dart';
import '../../shared/ui/region_image.dart';
import '../../widgets/cart/cart.dart';
import '../../widgets/product_grid/product_grid.dart';

class CatalogSections extends StatelessWidget {
  const CatalogSections({super.key, required this.onSearch});
  final VoidCallback onSearch;
  static const _groups = [
    (
      'Готовая еда',
      [
        'Завтраки',
        'Перекус',
        'Вторые блюда',
        'Первые блюда',
        'Салаты\nи закуски',
        'Блинчики',
      ],
    ),
    (
      'Мясо и птица',
      ['Свинина', 'Говядина', 'Курица', 'Утка', 'Фарш', 'Кости\nи субпродукты'],
    ),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (var group = 0; group < _groups.length; group++) ...[
        Text(_groups[group].$1, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = (constraints.maxWidth - 16) / 3;
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var index = 0; index < _groups[group].$2.length; index++)
                  SizedBox(
                    width: width,
                    child: AspectRatio(
                      aspectRatio: .79,
                      child: Material(
                        color: AppColors.soft,
                        borderRadius: BorderRadius.circular(16),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (_) => _CategoryPage(
                                label: _groups[group].$2[index].replaceAll(
                                  '\n',
                                  ' ',
                                ),
                                onSearch: onSearch,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(
                                  _groups[group].$2[index],
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    height: 1.15,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: SizedBox(
                                  width: double.infinity,
                                  child: RegionImage(
                                    region: FrameArtwork.category(
                                      group * 6 + index,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
      ],
    ],
  );
}

class _CategoryPage extends ConsumerStatefulWidget {
  const _CategoryPage({required this.label, required this.onSearch});
  final String label;
  final VoidCallback onSearch;

  @override
  ConsumerState<_CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends ConsumerState<_CategoryPage> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(newProductsProvider);
    final cart = ref.watch(cartProvider);
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 54),
                        child: Text(
                          widget.label,
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton.filled(
                          tooltip: 'Назад',
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.muted,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.chevron_left),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    controller: _scroll,
                    padding: EdgeInsets.fromLTRB(
                      16,
                      8,
                      16,
                      MediaQuery.paddingOf(context).bottom + 82,
                    ),
                    children: [
                      const Wrap(
                        spacing: 16,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Chip(label: Text('Сладкие')),
                          Text('Сытные'),
                          Text('С начинкой'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Сладкие',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      ProductGrid(products: products, showPromo: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingActions(
              onTop: () => _scroll.animateTo(
                0,
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOut,
              ),
              onSearch: widget.onSearch,
              onCatalog: () => Navigator.of(context).pop(),
              onCart: cart.lines.isEmpty ? null : () => showCart(context),
              total: formatRubles(cart.totalKopecks),
            ),
          ),
        ],
      ),
    );
  }
}
