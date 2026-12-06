import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/product/product_details_cubit.dart';
import '../../cubits/product/product_details_state.dart';
import '../../../domain/usecases/get_product_details.dart';
import '../../navigation.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/product_list.dart';
import '../../widgets/section_header.dart';
import '../../widgets/state_views.dart';
import '../../widgets/stars.dart';
import 'widgets/add_to_cart_bar.dart';
import 'widgets/color_size_selector.dart';
import 'widgets/expandable_section.dart';
import 'widgets/product_gallery.dart';
import 'widgets/reviews_section.dart';

class ProductScreen extends StatelessWidget {
  final String productId;
  const ProductScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProductDetailsCubit(context.read<GetProductDetails>(), productId)..load(),
      child: Scaffold(
        body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
          builder: (context, state) => switch (state) {
            ProductDetailsLoading() => const LoadingView(),
            ProductDetailsError(:final message) => SafeArea(
                child: Column(
                  children: [
                    const Align(alignment: Alignment.centerLeft, child: BackButton()),
                    Expanded(
                      child: ErrorView(
                        message: message,
                        onRetry: () => context.read<ProductDetailsCubit>().load(),
                      ),
                    ),
                  ],
                ),
              ),
            ProductDetailsSuccess s => _ProductContent(s),
          },
        ),
      ),
    );
  }
}

class _ProductContent extends StatelessWidget {
  final ProductDetailsSuccess state;
  const _ProductContent(this.state);

  @override
  Widget build(BuildContext context) {
    final details = state.details;

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 90),
          child: Column(
            children: [
              ProductGallery(
                productId: details.product.id,
                images: details.galleryImageUrls,
              ),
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
                  child: _ProductInfo(state),
                ),
              ),
              if (details.similarProducts.isNotEmpty) ...[
                const SectionHeader(
                  'Similar Product',
                  trailing: Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.dark),
                ),
                HorizontalProductList(
                  products: details.similarProducts,
                  onTap: (p) => AppNavigator.openProduct(context, p.id),
                ),
              ],
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: AddToCartBar(
            label: details.addToCartLabel,
            enabled: details.canAddToCart,
            productName: details.product.name,
          ),
        ),
      ],
    );
  }
}

class _ProductInfo extends StatelessWidget {
  final ProductDetailsSuccess state;
  const _ProductInfo(this.state);

  @override
  Widget build(BuildContext context) {
    final details = state.details;
    final cubit = context.read<ProductDetailsCubit>();
    const titleStyle =
        TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.dark);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(details.product.name, style: titleStyle)),
            Text(details.product.priceText, style: titleStyle),
          ],
        ),
        if (details.ratingCount > 0) ...[
          const SizedBox(height: 6),
          Row(children: [
            Stars(rating: details.rating, size: 16),
            const SizedBox(width: 6),
            Text('(${details.ratingCount})',
                style: const TextStyle(fontSize: 11, color: AppColors.grey)),
          ]),
        ],
        if (details.colors.isNotEmpty || details.sizes.isNotEmpty) ...[
          const SizedBox(height: 22),
          ColorSizeSelector(
            details: details,
            selectedColorId: state.selectedColorId,
            selectedSize: state.selectedSize,
            onColor: cubit.selectColor,
            onSize: cubit.selectSize,
          ),
        ],
        const SectionDivider(),
        ExpandableSection(
          title: 'Description',
          child: _Description(
            text: details.description,
            expanded: state.descriptionExpanded,
            onToggle: cubit.toggleDescription,
          ),
        ),
        const SectionDivider(),
        ExpandableSection(title: 'Reviews', child: ReviewsSection(details: details)),
        const SectionDivider(),
      ],
    );
  }
}

class _Description extends StatelessWidget {
  final String text;
  final bool expanded;
  final VoidCallback onToggle;

  const _Description({required this.text, required this.expanded, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontSize: 12, height: 1.6, color: AppColors.textGrey);
    if (text.isEmpty) return const Text('No description available.', style: style);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: style,
          maxLines: expanded ? null : 3,
          overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: onToggle,
          child: Text(
            expanded ? 'Read less' : 'Read more',
            style: const TextStyle(
                fontSize: 12,
                color: AppColors.dark,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline),
          ),
        ),
      ],
    );
  }
}
