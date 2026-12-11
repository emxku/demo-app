import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../entities/product/product.dart';
import '../../../entities/product/data/new_products_provider.dart'
    show heroProduct;
import '../../../features/cart/cart.dart';
import '../../../shared/format/format_rubles.dart';
import '../../../shared/model/frame_artwork.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/ui/floating_actions.dart';
import '../../../shared/ui/region_image.dart';
import '../../../widgets/cart/cart.dart';
import '../../../widgets/product_grid/product_grid.dart';
import '../../catalog/catalog.dart';
import 'hero_stories.dart';
import 'home_product_search.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final _scroll = ScrollController();
  bool _catalog = false;
  bool _now = true;
  double? _dragStart;
  double? _dragEnd;
  bool _settling = false;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _top() {
    if (_scroll.hasClients) {
      _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _selectCatalog(bool value) {
    if (_catalog == value) return;
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() => _catalog = value);
  }

  bool _snapHero(ScrollNotification notification, double stop) {
    if (_catalog || notification.depth != 0 || _settling) return false;
    if (notification is ScrollStartNotification) {
      _dragStart = notification.metrics.pixels;
      _dragEnd = null;
    } else if (notification is ScrollUpdateNotification &&
        notification.dragDetails != null) {
      _dragEnd = notification.metrics.pixels;
    } else if (notification is ScrollEndNotification ||
        (notification is ScrollUpdateNotification && _dragEnd != null)) {
      final start = _dragStart;
      final end = _dragEnd ?? notification.metrics.pixels;
      _dragStart = null;
      _dragEnd = null;
      if (start == null || end <= 0 || end == start) return false;
      final forward = end > start;
      if (forward ? start >= stop : end >= stop) return false;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted || !_scroll.hasClients || _catalog || _dragStart != null) {
          return;
        }
        _settling = true;
        await _scroll.animateTo(
          forward ? stop : 0,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
        );
        _settling = false;
      });
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(newProductsProvider);
    final cart = ref.watch(cartProvider);
    final insets = MediaQuery.paddingOf(context);
    final heroHeight = (MediaQuery.sizeOf(context).width * 1.49).clamp(
      360.0,
      MediaQuery.sizeOf(context).height * .8 < 360
          ? 360.0
          : MediaQuery.sizeOf(context).height * .8,
    );
    final stop = heroHeight - insets.top - 70;
    void search() => showHomeProductSearch(context, products);
    final tabs = AnimatedBuilder(
      animation: _scroll,
      builder: (context, child) {
        final collapsed =
            _catalog || (_scroll.hasClients && _scroll.offset >= stop - 1);
        return Material(
          color: AppColors.background,
          borderRadius: collapsed
              ? BorderRadius.zero
              : const BorderRadius.vertical(top: Radius.circular(20)),
          child: child,
        );
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Text(
                  'Войти в 24/7',
                  style: TextStyle(color: AppColors.raspberry),
                ),
              ),
              _Tab(
                label: 'Главная',
                selected: !_catalog,
                onTap: () => _selectCatalog(false),
              ),
              _Tab(
                label: 'Каталог',
                selected: _catalog,
                onTap: () => _selectCatalog(true),
              ),
            ],
          ),
        ),
      ),
    );
    return Scaffold(
      body: Stack(
        children: [
          NotificationListener<ScrollNotification>(
            onNotification: (event) => _snapHero(event, stop),
            child: ListView(
              controller: _scroll,
              padding: EdgeInsets.only(bottom: insets.bottom + 84),
              children: [
                if (!_catalog)
                  AnnotatedRegion<SystemUiOverlayStyle>(
                    value: SystemUiOverlayStyle.light,
                    child: Stack(
                      children: [
                        HeroStories(
                          scroll: _scroll,
                          height: heroHeight,
                          onAdd: () =>
                              ref.read(cartProvider.notifier).add(heroProduct),
                        ),
                        Positioned(
                          top: insets.top + 6,
                          left: 16,
                          right: 16,
                          child: _header(true),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: heroHeight - 20),
                          child: SizedBox(width: double.infinity, child: tabs),
                        ),
                      ],
                    ),
                  )
                else
                  Padding(
                    padding: EdgeInsets.fromLTRB(16, insets.top + 6, 16, 0),
                    child: _header(false),
                  ),
                if (_catalog) tabs,
                Padding(
                  padding: EdgeInsets.fromLTRB(16, _catalog ? 12 : 0, 16, 0),
                  child: _catalog
                      ? CatalogSections(onSearch: search)
                      : const _HomeSections(),
                ),
              ],
            ),
          ),
          if (_catalog && insets.top > 0)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: insets.top,
              child: const AnnotatedRegion<SystemUiOverlayStyle>(
                value: SystemUiOverlayStyle.dark,
                child: ColoredBox(color: AppColors.background),
              ),
            ),
          if (!_catalog && insets.top > 0)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: insets.top + 56,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _scroll,
                  builder: (context, child) =>
                      _scroll.hasClients && _scroll.offset >= stop - 1
                      ? child!
                      : const SizedBox.shrink(),
                  child: AnnotatedRegion<SystemUiOverlayStyle>(
                    value: SystemUiOverlayStyle.dark,
                    child: ColoredBox(
                      color: AppColors.background,
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(16, insets.top, 16, 0),
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: _header(false),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingActions(
              onTop: _top,
              onSearch: search,
              searchHint: 'Нежные сырники',
              onCart: cart.lines.isEmpty ? null : () => showCart(context),
              total: formatRubles(cart.totalKopecks),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(bool overHero) {
    final color = overHero ? Colors.white : AppColors.ink;
    return Column(
      children: [
        Row(
          children: [
            _HeaderIcon(icon: Icons.account_circle_outlined, label: 'Профиль'),
            const SizedBox(width: 4),
            Expanded(
              child: overHero
                  ? DecoratedBox(
                      decoration: BoxDecoration(
                        color: const Color(0xB33A3026),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Row(
                        children: [
                          for (final (label, now) in [
                            ('Сейчас', true),
                            ('Другое время', false),
                          ])
                            Expanded(
                              child: TextButton(
                                onPressed: () => setState(() => _now = now),
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  minimumSize: const Size(0, 36),
                                  backgroundColor: _now == now
                                      ? AppColors.raspberry
                                      : Colors.transparent,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                ),
                                child: Text(label, textAlign: TextAlign.center),
                              ),
                            ),
                        ],
                      ),
                    )
                  : _Address(color: color, now: _now),
            ),
            const SizedBox(width: 4),
            const _HeaderIcon(
              icon: Icons.chat_bubble_outline,
              label: 'Чат',
              dot: true,
            ),
          ],
        ),
        if (overHero) ...[
          const SizedBox(height: 6),
          _Address(color: color, now: _now),
        ],
      ],
    );
  }
}

class _Address extends StatelessWidget {
  const _Address({required this.color, required this.now});
  final Color color;
  final bool now;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        now ? 'Доставка' : 'Доставка в другое время',
        textAlign: TextAlign.center,
        style: TextStyle(color: color, fontSize: 12),
      ),
      Text(
        'Комсомольский пр-кт, … ⌄',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: color,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}

class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon({
    required this.icon,
    required this.label,
    this.dot = false,
  });
  final IconData icon;
  final String label;
  final bool dot;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: label,
    child: Stack(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: AppColors.iconBackground,
          foregroundColor: Colors.white,
          child: Icon(icon, size: 22),
        ),
        if (dot)
          const Positioned(
            top: 0,
            right: 0,
            child: CircleAvatar(
              radius: 6,
              backgroundColor: AppColors.raspberry,
            ),
          ),
      ],
    ),
  );
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onTap,
    style: TextButton.styleFrom(
      foregroundColor: AppColors.muted,
      backgroundColor: selected ? AppColors.soft : Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 16),
    ),
    child: Text(label),
  );
}

class _HomeSections extends ConsumerWidget {
  const _HomeSections();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(newProductsProvider);
    final title = Theme.of(context).textTheme.titleMedium;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                const Positioned(
                  top: 0,
                  bottom: 0,
                  right: 16,
                  width: 110,
                  child: RegionImage(
                    region: FrameArtwork.balance,
                    fit: BoxFit.contain,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 112, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Малиновый баланс',
                        style: TextStyle(color: AppColors.muted),
                      ),
                      const Text(
                        '✿ 0',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 19,
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(
                              const SnackBar(
                                content: Text('QR-код недоступен в демо'),
                              ),
                            ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.raspberry,
                          side: const BorderSide(color: AppColors.raspberry),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          minimumSize: const Size(0, 32),
                        ),
                        child: const Text(
                          'Примените QR-код',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Подборки', style: title),
        const SizedBox(height: 8),
        SizedBox(
          height: 144,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.zero,
            itemCount: 3,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              const collections = [
                ('Укрепляем иммунитет', 'immunity'),
                ('Под кино', 'movie'),
                ('Любимкам!', 'love'),
              ];
              final (label, artwork) = collections[index];
              return ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/collections/$artwork.jpg',
                  width: 105,
                  height: 144,
                  fit: BoxFit.cover,
                  semanticLabel: label,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        Text('Новинки', style: title),
        const SizedBox(height: 10),
        ProductGrid(
          products: products
              .where(
                (product) => const {
                  'caesar-shrimp-180',
                  'meatballs',
                  'chicken-caesar',
                }.contains(product.id),
              )
              .toList(),
          showNewArrivals: true,
        ),
        const SizedBox(height: 18),
        Text('Вам может понравиться', style: title),
        const SizedBox(height: 10),
        ProductGrid(products: products),
      ],
    );
  }
}
