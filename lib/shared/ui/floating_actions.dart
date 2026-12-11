import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class FloatingActions extends StatelessWidget {
  const FloatingActions({
    super.key,
    required this.onTop,
    required this.onSearch,
    this.onCart,
    this.total,
    this.searchHint,
    this.onCatalog,
  });

  final VoidCallback onTop;
  final VoidCallback onSearch;
  final VoidCallback? onCatalog;
  final VoidCallback? onCart;
  final String? total;
  final String? searchHint;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0x00F2F2F2), Color(0xF5F2F2F2)],
      ),
    ),
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
        child: Row(
          children: [
            _RoundButton(
              label: 'Наверх',
              icon: Icons.keyboard_arrow_up,
              action: onTop,
            ),
            const SizedBox(width: 8),
            if (searchHint == null)
              _RoundButton(label: 'Поиск', icon: Icons.search, action: onSearch)
            else
              Flexible(
                flex: 5,
                child: Tooltip(
                  message: 'Поиск',
                  child: FilledButton.icon(
                    onPressed: onSearch,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      backgroundColor: AppColors.iconBackground,
                    ),
                    icon: const Icon(Icons.search, size: 22),
                    label: Text(
                      searchHint!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
            const Spacer(),
            if (onCatalog != null) ...[
              _RoundButton(
                label: 'Каталог',
                icon: Icons.storefront_outlined,
                action: onCatalog!,
              ),
              const SizedBox(width: 8),
            ],
            if (onCart != null)
              Expanded(
                flex: 4,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton(
                    key: const ValueKey('open-cart'),
                    onPressed: onCart,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.shopping_basket_outlined, size: 20),
                          const SizedBox(width: 6),
                          Text(total ?? ''),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.label,
    required this.icon,
    required this.action,
  });
  final String label;
  final IconData icon;
  final VoidCallback action;
  @override
  Widget build(BuildContext context) => IconButton.filled(
    tooltip: label,
    onPressed: action,
    style: IconButton.styleFrom(
      fixedSize: const Size.square(44),
      backgroundColor: AppColors.iconBackground,
      foregroundColor: Colors.white,
    ),
    icon: Icon(icon, size: 22),
  );
}
