import 'package:flutter/foundation.dart';

/// Wishlist state, shared across the app via provider. The original
/// Wishlist screen just showed every product in products.dart regardless
/// of its `isWishlist` flag — this provider gives it a real, working set
/// of wishlisted product ids that any screen can toggle/read.
class WishlistProvider extends ChangeNotifier {
  final Set<int> _wishlistedIds = {};

  Set<int> get wishlistedIds => Set.unmodifiable(_wishlistedIds);

  bool isWishlisted(int productId) => _wishlistedIds.contains(productId);

  void toggle(int productId) {
    if (_wishlistedIds.contains(productId)) {
      _wishlistedIds.remove(productId);
    } else {
      _wishlistedIds.add(productId);
    }
    notifyListeners();
  }

  void add(int productId) {
    if (_wishlistedIds.add(productId)) notifyListeners();
  }

  void remove(int productId) {
    if (_wishlistedIds.remove(productId)) notifyListeners();
  }

  int get count => _wishlistedIds.length;
}
