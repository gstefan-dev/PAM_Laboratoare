import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/app_image.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _Category(icon: 'Vector.png', label: 'Women', selected: true),
          _Category(icon: 'Vector_1.png', label: 'Men'),
          _Category(icon: 'Group_33121.png', label: 'Accessories', fullImage: true),
          _Category(icon: 'Group_33120.png', label: 'Beauty', fullImage: true),
        ],
      ),
    );
  }
}

class _Category extends StatelessWidget {
  final String icon;
  final String label;
  final bool selected;

  /// true = imaginea conține deja cercul gri (din design)
  final bool fullImage;

  const _Category({
    required this.icon,
    required this.label,
    this.selected = false,
    this.fullImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 46,
          height: 46,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: selected ? Border.all(color: AppColors.orange, width: 1.5) : null,
          ),
          child: fullImage
              ? AppImage(icon, fit: BoxFit.contain)
              : Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? AppColors.brown : AppColors.light,
                  ),
                  padding: const EdgeInsets.all(11),
                  child: AppImage(icon, fit: BoxFit.contain),
                ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: TextStyle(
              fontSize: 10,
              color: selected ? AppColors.dark : AppColors.grey,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            )),
      ],
    );
  }
}
