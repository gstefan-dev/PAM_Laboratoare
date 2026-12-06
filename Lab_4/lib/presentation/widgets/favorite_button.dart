import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/favorites/favorites_cubit.dart';
import '../../core/theme/app_colors.dart';

/// Inimioară rotundă albă. Citește și schimbă starea din FavoritesCubit.
class FavoriteButton extends StatelessWidget {
  final String productId;
  final double size;

  const FavoriteButton({super.key, required this.productId, this.size = 34});

  @override
  Widget build(BuildContext context) {
    // se redesenează doar când se schimbă favoritele
    final isFavorite = context.select<FavoritesCubit, bool>(
      (cubit) => cubit.state.contains(productId),
    );

    return GestureDetector(
      onTap: () => context.read<FavoritesCubit>().toggle(productId),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8),
          ],
        ),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: isFavorite ? AppColors.red : AppColors.grey,
          size: size * 0.55,
        ),
      ),
    );
  }
}
