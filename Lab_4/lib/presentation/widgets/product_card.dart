import 'package:flutter/material.dart';
import '../../domain/entities/product.dart';
import '../../core/theme/app_colors.dart';
import 'app_image.dart';
import 'favorite_button.dart';

/// Card de produs: poză, nume, preț. Folosit în Home, Catalog și Similar Product.
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;

  /// null = cardul ia toată lățimea disponibilă (ex. în grid).
  final double? width;
  final bool showFavorite;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.width = 126,
    this.showFavorite = false,
  });

  /// Înălțimea totală, ca să știe listele cât spațiu să lase.
  static double heightFor(double width) => width * 172 / 126 + 56;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AspectRatio(
                aspectRatio: 126 / 172,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppImage(product.imageUrl, alignment: Alignment.topCenter),
                    if (showFavorite)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: FavoriteButton(productId: product.id, size: 28),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: AppColors.dark)),
            const SizedBox(height: 2),
            Text(product.priceText,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.dark)),
          ],
        ),
      ),
    );
  }
}
