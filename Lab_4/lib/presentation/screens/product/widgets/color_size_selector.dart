import 'package:flutter/material.dart';
import '../../../../domain/entities/product_details.dart';
import '../../../../core/theme/app_colors.dart';

/// Afișează culorile și mărimile. Alegerea se păstrează în ProductDetailsCubit,
/// aici doar desenăm și anunțăm ce s-a apăsat.
class ColorSizeSelector extends StatelessWidget {
  final ProductDetails details;
  final String? selectedColorId;
  final String? selectedSize;
  final ValueChanged<String> onColor;
  final ValueChanged<String> onSize;

  const ColorSizeSelector({
    super.key,
    required this.details,
    required this.selectedColorId,
    required this.selectedSize,
    required this.onColor,
    required this.onSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Color', style: TextStyle(fontSize: 12, color: AppColors.grey)),
              const SizedBox(height: 10),
              Row(
                children: [
                  for (final c in details.colors) _colorDot(c, c.id == selectedColorId),
                ],
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Size', style: TextStyle(fontSize: 12, color: AppColors.grey)),
            const SizedBox(height: 10),
            Row(
              children: [
                for (final s in details.sizes)
                  _sizeDot(s, s == selectedSize, details.isSizeAvailable(s)),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _colorDot(ProductColor c, bool selected) {
    return GestureDetector(
      onTap: () => onColor(c.id),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
              color: selected ? const Color(0xFFDDDDDD) : Colors.transparent, width: 1.5),
        ),
        child: Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(color: Color(c.argb), shape: BoxShape.circle),
        ),
      ),
    );
  }

  Widget _sizeDot(String size, bool selected, bool available) {
    return GestureDetector(
      onTap: available ? () => onSize(size) : null,
      child: Container(
        margin: const EdgeInsets.only(left: 8),
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.dark : AppColors.light,
          shape: BoxShape.circle,
        ),
        child: Text(size,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selected
                  ? Colors.white
                  : available
                      ? AppColors.dark
                      : const Color(0xFFCCCCCC), // indisponibil
            )),
      ),
    );
  }
}
