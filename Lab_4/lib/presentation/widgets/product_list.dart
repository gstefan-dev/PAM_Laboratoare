import 'package:flutter/material.dart';
import '../../domain/entities/product.dart';
import 'product_card.dart';

/// Listă orizontală de ProductCard. Folosită în Home și la Similar Product.
class HorizontalProductList extends StatelessWidget {
  final List<Product> products;
  final void Function(Product product) onTap;

  const HorizontalProductList({super.key, required this.products, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ProductCard.heightFor(126),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: products.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (_, i) => ProductCard(
          product: products[i],
          onTap: () => onTap(products[i]),
        ),
      ),
    );
  }
}
