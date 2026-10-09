import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/app_image.dart';
import '../../../widgets/stars.dart';

class ReviewsSection extends StatelessWidget {
  const ReviewsSection({super.key});

  static const _ratings = [[5, 80], [4, 12], [3, 5], [2, 3], [1, 0]];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _RatingSummary(),
        const SizedBox(height: 14),
        for (final r in _ratings) _RatingBar(stars: r[0], percent: r[1]),
        const SizedBox(height: 12),
        const Row(
          children: [
            Text('47 Reviews', style: TextStyle(fontSize: 12, color: AppColors.grey)),
            Spacer(),
            Text('WRITE A REVIEW',
                style: TextStyle(fontSize: 11, color: AppColors.grey, letterSpacing: 0.5)),
            SizedBox(width: 6),
            Icon(Icons.edit_outlined, size: 14, color: AppColors.grey),
          ],
        ),
        const SizedBox(height: 20),
        const ReviewTile(
          avatar: 'avatar_jennifer.png',
          name: 'Jennifer Rose',
          text:
              'I love it. Awesome customer service!! Helped me out with adding an additional item to my order. Thanks again!',
        ),
        const SizedBox(height: 20),
        const ReviewTile(
          avatar: 'avatar_kelly.png',
          name: 'Kelly Rihana',
          text: "I'm very happy with order, It was delivered on and good quality. Recommended!",
        ),
      ],
    );
  }
}

class _RatingSummary extends StatelessWidget {
  const _RatingSummary();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text('4.9',
            style: TextStyle(
                fontSize: 38, height: 1, fontWeight: FontWeight.w700, color: AppColors.dark)),
        SizedBox(width: 8),
        Padding(
          padding: EdgeInsets.only(bottom: 4),
          child: Text('OUT OF 5', style: TextStyle(fontSize: 11, color: AppColors.grey)),
        ),
        Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Stars(size: 18),
            SizedBox(height: 4),
            Text('83 ratings', style: TextStyle(fontSize: 11, color: AppColors.grey)),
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
  final String avatar, name, text;
  const ReviewTile({super.key, required this.avatar, required this.name, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ClipOval(child: SizedBox(width: 38, height: 38, child: AppImage(avatar))),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.dark)),
                const SizedBox(height: 2),
                const Stars(size: 12),
              ],
            ),
            const Spacer(),
            const Text('5m ago', style: TextStyle(fontSize: 11, color: AppColors.grey)),
          ],
        ),
        const SizedBox(height: 10),
        Text(text,
            style: const TextStyle(fontSize: 12, height: 1.5, color: Color(0xFF555555))),
      ],
    );
  }
}
