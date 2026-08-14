import 'package:flutter/foundation.dart';
import 'package:sukira_ecom/models/product_model.dart';

/// A single line item in the cart: a product plus the quantity and any
/// selected variant (size/shade) for that line.
class CartItem {
  final Product product;
  int quantity;
  String? selectedSize;
  String? selectedShade;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.selectedSize,
    this.selectedShade,
  });

  num get lineTotal => product.discountPrice * quantity;
  num get lineOriginalTotal => product.price * quantity;

  /// A stable key so the same product+variant combination is treated as
  /// one line in the cart (adding it again just bumps the quantity),
  /// while a different shade/size of the same product is a separate line.
  String get key => '${product.id}_${selectedSize ?? ''}_${selectedShade ?? ''}';
}

/// Cart state, shared across the app via provider. This was previously an
/// empty file — CartScreen used a hardcoded local list instead. Screens
/// should be migrated (Priority 3) to read from this provider via
/// `context.watch<CartProvider>()` / `context.read<CartProvider>()`
/// instead of hardcoding cart items.
class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList(growable: false);

  int get itemCount => _items.values.fold(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => _items.isEmpty;

  num get subtotal => _items.values.fold(0, (sum, item) => sum + item.lineOriginalTotal);

  num get total => _items.values.fold(0, (sum, item) => sum + item.lineTotal);

  num get totalSavings => subtotal - total;

  void addToCart(
    Product product, {
    int quantity = 1,
    String? selectedSize,
    String? selectedShade,
  }) {
    final item = CartItem(
      product: product,
      quantity: quantity,
      selectedSize: selectedSize,
      selectedShade: selectedShade,
    );

    if (_items.containsKey(item.key)) {
      _items[item.key]!.quantity += quantity;
    } else {
      _items[item.key] = item;
    }
    notifyListeners();
  }

  void removeItem(String key) {
    _items.remove(key);
    notifyListeners();
  }

  void incrementQuantity(String key, {int max = 10}) {
    final item = _items[key];
    if (item != null && item.quantity < max) {
      item.quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String key) {
    final item = _items[key];
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity--;
      notifyListeners();
    } else {
      removeItem(key);
    }
  }

  bool isInCart(int productId) {
    return _items.values.any((item) => item.product.id == productId);
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
