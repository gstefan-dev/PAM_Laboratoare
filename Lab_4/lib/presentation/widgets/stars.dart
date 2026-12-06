import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// 5 stele; câte sunt pline depinde de [rating] (0–5).
class Stars extends StatelessWidget {
  final double rating;
  final double size;

  const Stars({super.key, this.rating = 5, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final IconData icon;
        if (rating >= i + 1) {
          icon = Icons.star_rounded;
        } else if (rating > i) {
          icon = Icons.star_half_rounded;
        } else {
          icon = Icons.star_outline_rounded;
        }
        return Icon(icon, color: AppColors.green, size: size);
      }),
    );
  }
}
