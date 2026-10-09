import 'package:flutter/material.dart';
import '../../data/products.dart';
import '../../theme/app_colors.dart';
import '../../widgets/product_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stars.dart';
import 'widgets/add_to_cart_bar.dart';
import 'widgets/color_size_selector.dart';
import 'widgets/expandable_section.dart';
import 'widgets/product_gallery.dart';
import 'widgets/reviews_section.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 90),
            child: Column(
              children: [
                // aceeași poză de 3 ori, ca în design (3 puncte în galerie)
                const ProductGallery(images: [
                  'sportwear_full.png',
                  'sportwear_full.png',
                  'sportwear_full.png',
                ]),
                Transform.translate(
                  offset: const Offset(0, -26),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 26, 20, 0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 16,
                          offset: const Offset(0, -4),
                        ),
                      ],
                    ),
                    child: const _ProductDetails(),
                  ),
                ),
                const SectionHeader(
                  'Similar Product',
                  trailing: Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.dark),
                ),
                SizedBox(
                  height: 232,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [for (final p in similarProducts) ProductCard(product: p)],
                  ),
                ),
              ],
            ),
          ),
          const Positioned(left: 0, right: 0, bottom: 0, child: AddToCartBar()),
        ],
      ),
    );
  }
}

class _ProductDetails extends StatelessWidget {
  const _ProductDetails();

  @override
  Widget build(BuildContext context) {
    const titleStyle =
        TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.dark);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Sportwear Set', style: titleStyle),
            Text('\$ 80.00', style: titleStyle),
          ],
        ),
        const SizedBox(height: 6),
        const Row(children: [
          Stars(size: 16),
          SizedBox(width: 6),
          Text('(83)', style: TextStyle(fontSize: 11, color: AppColors.grey)),
        ]),
        const SizedBox(height: 22),
        const ColorSizeSelector(),
        const SectionDivider(),
        ExpandableSection(
          title: 'Description',
          child: RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 12, height: 1.6, color: AppColors.textGrey),
              children: [
                TextSpan(
                    text:
                        'Sportwear is no longer under culture, it is no longer indie or cobbled together as it once was. Sport is fashion today. The top is oversized in fit and style, may need to size down. '),
                TextSpan(
                  text: 'Read more',
                  style: TextStyle(
                      color: AppColors.dark,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline),
                ),
              ],
            ),
          ),
        ),
        const SectionDivider(),
        const ExpandableSection(title: 'Reviews', child: ReviewsSection()),
        const SectionDivider(),
      ],
    );
  }
}
