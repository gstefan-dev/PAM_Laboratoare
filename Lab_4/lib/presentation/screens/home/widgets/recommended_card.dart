import 'package:flutter/material.dart';
import '../../../../domain/entities/product.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../widgets/app_image.dart';

class RecommendedCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;

  const RecommendedCard({super.key, required this.product, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 210,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(10)),
              child: SizedBox(width: 66, height: 66, child: AppImage(product.imageUrl)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
          ],
        ),
      ),
    );
  }
}
