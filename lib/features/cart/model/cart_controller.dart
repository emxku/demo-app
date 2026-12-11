import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../entities/product/product.dart';

class CartLine {
  const CartLine({required this.product, required this.quantity})
    : assert(quantity > 0);

  final Product product;
  final int quantity;
  int get totalKopecks => product.priceKopecks * quantity;
}

class CartState {
  CartState(Iterable<CartLine> lines) : lines = List.unmodifiable(lines);

  final List<CartLine> lines;
  int get totalQuantity => lines.fold(0, (sum, line) => sum + line.quantity);
  int get totalKopecks => lines.fold(0, (sum, line) => sum + line.totalKopecks);

  int quantityFor(String productId) {
    for (final line in lines) {
      if (line.product.id == productId) return line.quantity;
    }
    return 0;
  }
}

//локально храним пока работает приложуха, потом данные дропаются
final cartProvider = NotifierProvider<CartController, CartState>(
  CartController.new,
);

class CartController extends Notifier<CartState> {
  @override
  CartState build() => CartState(const []);

  void add(Product product) {
    if (state.quantityFor(product.id) > 0) {
      increment(product.id);
      return;
    }
    state = CartState([
      ...state.lines,
      CartLine(product: product, quantity: 1),
    ]);
  }

  void increment(String productId) {
    if (state.quantityFor(productId) == 0) return;
    state = CartState([
      for (final line in state.lines)
        if (line.product.id == productId)
          CartLine(product: line.product, quantity: line.quantity + 1)
        else
          line,
    ]);
  }

  void decrement(String productId) {
    final quantity = state.quantityFor(productId);
    if (quantity == 0) return;
    if (quantity == 1) {
      remove(productId);
      return;
    }
    state = CartState([
      for (final line in state.lines)
        if (line.product.id == productId)
          CartLine(product: line.product, quantity: line.quantity - 1)
        else
          line,
    ]);
  }

  void remove(String productId) {
    if (state.quantityFor(productId) == 0) return;
    state = CartState(
      state.lines.where((line) => line.product.id != productId),
    );
  }
}
