String formatRubles(int kopecks) {
  final absolute = kopecks.abs();
  final rubles = (absolute ~/ 100).toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '\u00A0',
  );
  final sign = kopecks < 0 ? '−' : '';
  final remainder = absolute % 100;
  return remainder == 0
      ? '$sign$rubles ₽'
      : '$sign$rubles,${remainder.toString().padLeft(2, '0')} ₽';
}
