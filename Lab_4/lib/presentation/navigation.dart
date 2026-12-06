import 'package:flutter/material.dart';

import 'screens/catalog/catalog_screen.dart';
import 'screens/product/product_screen.dart';

/// Toate navigările într-un singur loc.
class AppNavigator {
  static void openProduct(BuildContext context, String productId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductScreen(productId: productId)),
    );
  }

  static void openCatalog(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CatalogScreen()),
    );
  }
}
