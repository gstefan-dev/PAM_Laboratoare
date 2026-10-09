import 'package:flutter/material.dart';
import '../../data/products.dart';
import '../../widgets/product_card.dart';
import '../../widgets/section_header.dart';
import '../product/product_screen.dart';
import 'widgets/category_list.dart';
import 'widgets/hero_banner.dart';
import 'widgets/new_collection_banner.dart';
import 'widgets/recommended_card.dart';
import 'widgets/top_bar.dart';
import 'widgets/top_collection.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openProduct(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProductScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const TopBar(),
            const SizedBox(height: 20),
            const CategoryList(),
            const SizedBox(height: 20),
            const HeroBanner(),
            const SizedBox(height: 26),
            const SectionHeader('Feature Products'),
            SizedBox(
              height: 232,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  for (final p in featuredProducts)
                    ProductCard(
                      product: p,
                      onTap: p.name == 'Sportwear Set'
                          ? () => _openProduct(context)
                          : null,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const NewCollectionBanner(),
            const SizedBox(height: 26),
            const SectionHeader('Recommended'),
            SizedBox(
              height: 66,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  for (final p in recommendedProducts) RecommendedCard(product: p),
                ],
              ),
            ),
            const SizedBox(height: 26),
            const SectionHeader('Top Collection'),
            const TopCollection(),
          ],
        ),
      ),
    );
  }
}
