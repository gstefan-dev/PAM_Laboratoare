import 'package:flutter/material.dart';
import '../../../../domain/entities/home_feed.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../widgets/app_image.dart';

/// Iconițele din JSON sunt SVG; folosim PNG-urile din design, după id.
const _icons = {
  'women': 'Vector.png',
  'men': 'Vector_1.png',
  'accessories': 'Group_33121.png',
  'beauty': 'Group_33120.png',
};

class CategoryList extends StatelessWidget {
  final List<StoreCategory> categories;
  final String selectedId;
  final ValueChanged<String> onSelect;

  const CategoryList({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final c in categories)
            GestureDetector(
              onTap: () => onSelect(c.id),
              child: _CategoryItem(category: c, selected: c.id == selectedId),
            ),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final StoreCategory category;
  final bool selected;

  const _CategoryItem({required this.category, required this.selected});

  @override
  Widget build(BuildContext context) {
    final icon = _icons[category.id] ?? '';
    // Accessories/Beauty: PNG-ul conține deja cercul gri
    final fullImage = category.id == 'accessories' || category.id == 'beauty';

    return Column(
      children: [
        Container(
          width: 46,
          height: 46,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? AppColors.orange : Colors.transparent,
              width: 1.5,
            ),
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
        Text(category.name,
            style: TextStyle(
              fontSize: 10,
              color: selected ? AppColors.dark : AppColors.grey,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            )),
      ],
    );
  }
}
