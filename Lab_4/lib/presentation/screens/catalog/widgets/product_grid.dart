import 'package:flutter/material.dart';
import '../../../../domain/entities/product.dart';
import '../../../navigation.dart';
import '../../../widgets/product_card.dart';

/// Grid cu 2 coloane de produse, fiecare cu buton de favorite.
class ProductGrid extends StatelessWidget {
  final List<Product> products;
  const ProductGrid({super.key, required this.products});

  static const _padding = 20.0;
  static const _gap = 14.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - _padding * 2 - _gap) / 2;

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(_padding, 4, _padding, 24),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: _gap,
            mainAxisSpacing: 18,
            mainAxisExtent: ProductCard.heightFor(cardWidth),
          ),
          itemCount: products.length,
          itemBuilder: (context, i) => ProductCard(
            product: products[i],
            width: null,
            showFavorite: true,
            onTap: () => AppNavigator.openProduct(context, products[i].id),
          ),
        );
      },
    );
  }
}
