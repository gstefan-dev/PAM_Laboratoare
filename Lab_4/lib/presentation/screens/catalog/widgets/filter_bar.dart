import 'package:flutter/material.dart';
import '../../../cubits/catalog/catalog_state.dart';
import '../../../../core/theme/app_colors.dart';

const _filterLabels = {
  CatalogFilter.all: 'All',
  CatalogFilter.favorites: 'Favorites',
  CatalogFilter.under40: 'Under \$40',
  CatalogFilter.over40: '\$40+',
};

const _sortLabels = {
  CatalogSort.none: 'Default',
  CatalogSort.priceAsc: 'Price: low → high',
  CatalogSort.priceDesc: 'Price: high → low',
  CatalogSort.nameAsc: 'Name: A → Z',
};

/// Chip-uri de filtrare + meniu de sortare.
class FilterBar extends StatelessWidget {
  final CatalogFilter filter;
  final CatalogSort sort;
  final ValueChanged<CatalogFilter> onFilter;
  final ValueChanged<CatalogSort> onSort;

  const FilterBar({
    super.key,
    required this.filter,
    required this.sort,
    required this.onFilter,
    required this.onSort,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 8, bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final f in CatalogFilter.values)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(_filterLabels[f]!),
                        selected: f == filter,
                        onSelected: (_) => onFilter(f),
                        showCheckmark: false,
                        selectedColor: AppColors.dark,
                        backgroundColor: AppColors.light,
                        side: BorderSide.none,
                        labelStyle: TextStyle(
                          fontSize: 12,
                          color: f == filter ? Colors.white : AppColors.dark,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          PopupMenuButton<CatalogSort>(
            tooltip: 'Sort',
            initialValue: sort,
            onSelected: onSort,
            icon: Icon(
              Icons.sort_rounded,
              color: sort == CatalogSort.none ? AppColors.grey : AppColors.dark,
            ),
            itemBuilder: (_) => [
              for (final s in CatalogSort.values)
                PopupMenuItem(value: s, child: Text(_sortLabels[s]!)),
            ],
          ),
        ],
      ),
    );
  }
}
