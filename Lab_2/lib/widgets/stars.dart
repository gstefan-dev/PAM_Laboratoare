import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class Stars extends StatelessWidget {
  final double size;
  final int count;
  const Stars({super.key, this.size = 14, this.count = 5});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        count,
        (_) => Icon(Icons.star_rounded, color: AppColors.green, size: size),
      ),
    );
  }
}
