import 'package:flutter/material.dart';
import 'product_catalog.dart';

/// Centralized state manager for user's Wishlist / Favorites.
/// Uses Flutter's ValueNotifier for reactive updates across all screens.
class FavoritesManager {
  FavoritesManager._internal() {
    // Pre-populate with initial favorite items for demonstration
    _favorites = [mockProducts[0], mockProducts[3]];
    favoritesNotifier = ValueNotifier<List<Product>>(List.unmodifiable(_favorites));
  }

  static final FavoritesManager instance = FavoritesManager._internal();

  late List<Product> _favorites;
  late final ValueNotifier<List<Product>> favoritesNotifier;

  List<Product> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(Product product) {
    return _favorites.any((p) => p.name.toLowerCase() == product.name.toLowerCase());
  }

  bool isFavoriteByName(String productName) {
    return _favorites.any((p) => p.name.toLowerCase() == productName.toLowerCase());
  }

  void toggleFavorite(Product product, {BuildContext? context}) {
    final alreadyFav = isFavorite(product);
    if (alreadyFav) {
      _favorites.removeWhere((p) => p.name.toLowerCase() == product.name.toLowerCase());
    } else {
      _favorites.add(product);
    }
    favoritesNotifier.value = List.unmodifiable(_favorites);

    if (context != null && context.mounted) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                alreadyFav ? Icons.favorite_border_rounded : Icons.favorite_rounded,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                alreadyFav ? 'Removed from Wishlist' : 'Added to Wishlist!',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          backgroundColor: alreadyFav ? const Color(0xFF1E2530) : const Color(0xFFE11D48),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: const EdgeInsets.only(bottom: 24, left: 20, right: 20),
        ),
      );
    }
  }

  void removeFavorite(Product product) {
    _favorites.removeWhere((p) => p.name.toLowerCase() == product.name.toLowerCase());
    favoritesNotifier.value = List.unmodifiable(_favorites);
  }

  void clearAll() {
    _favorites.clear();
    favoritesNotifier.value = List.unmodifiable(_favorites);
  }
}
