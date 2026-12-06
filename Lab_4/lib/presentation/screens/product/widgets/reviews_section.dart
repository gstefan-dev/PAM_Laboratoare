import 'package:flutter/material.dart';
import '../../../../domain/entities/product_details.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../widgets/app_image.dart';
import '../../../widgets/stars.dart';

class ReviewsSection extends StatelessWidget {
  final ProductDetails details;
  const ReviewsSection({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    // starea Empty pentru recenzii
    if (details.reviews.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(Icons.rate_review_outlined, color: AppColors.grey, size: 20),
            SizedBox(width: 8),
            Text('No reviews yet', style: TextStyle(fontSize: 12, color: AppColors.grey)),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _RatingSummary(rating: details.rating, count: details.ratingCount),
        const SizedBox(height: 14),
        for (final r in details.ratingBreakdown)
          _RatingBar(stars: r.stars, percent: r.percentage),
        const SizedBox(height: 12),
        Row(
          children: [
            Text('${details.reviewCount} Reviews',
                style: const TextStyle(fontSize: 12, color: AppColors.grey)),
            const Spacer(),
            const Text('WRITE A REVIEW',
                style: TextStyle(fontSize: 11, color: AppColors.grey, letterSpacing: 0.5)),
            const SizedBox(width: 6),
            const Icon(Icons.edit_outlined, size: 14, color: AppColors.grey),
          ],
        ),
        for (final review in details.reviews) ...[
          const SizedBox(height: 20),
          ReviewTile(review: review),
        ],
      ],
    );
  }
}

class _RatingSummary extends StatelessWidget {
  final double rating;
  final int count;
  const _RatingSummary({required this.rating, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(rating.toStringAsFixed(1),
            style: const TextStyle(
                fontSize: 38, height: 1, fontWeight: FontWeight.w700, color: AppColors.dark)),
        const SizedBox(width: 8),
        const Padding(
          padding: EdgeInsets.only(bottom: 4),
          child: Text('OUT OF 5', style: TextStyle(fontSize: 11, color: AppColors.grey)),
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Stars(rating: rating, size: 18),
            const SizedBox(height: 4),
            Text('$count ratings',
                style: const TextStyle(fontSize: 11, color: AppColors.grey)),
          ],
        ),
      ],
    );
  }
}

class _RatingBar extends StatelessWidget {
  final int stars, percent;
  const _RatingBar({required this.stars, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text('$stars', style: const TextStyle(fontSize: 12, color: AppColors.dark)),
          const SizedBox(width: 4),
          const Icon(Icons.star_rounded, color: AppColors.green, size: 14),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percent / 100,
                minHeight: 6,
                color: AppColors.green,
                backgroundColor: AppColors.light,
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 32,
            child: Text('$percent%',
                textAlign: TextAlign.right,
                style: const TextStyle(fontSize: 11, color: AppColors.grey)),
          ),
        ],
      ),
    );
  }
}

class ReviewTile extends StatelessWidget {
  final Review review;
  const ReviewTile({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ClipOval(
              child: SizedBox(width: 38, height: 38, child: AppImage(review.avatarUrl)),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(review.author,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.dark)),
                const SizedBox(height: 2),
                Stars(rating: review.rating, size: 12),
              ],
            ),
            const Spacer(),
            Text(review.createdAtLabel,
                style: const TextStyle(fontSize: 11, color: AppColors.grey)),
          ],
        ),
        const SizedBox(height: 10),
        Text(review.text,
            style: const TextStyle(fontSize: 12, height: 1.5, color: Color(0xFF555555))),
      ],
    );
  }
}
